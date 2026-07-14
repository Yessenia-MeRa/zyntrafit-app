import 'package:flutter/material.dart';
import 'package:zyntra_fit/l10n/app_localizations.dart';
import '../widgets/bmi_chart.dart';
import '../constants/app_colors.dart';
import '../models/bmi_record.dart';
import '../services/bmi_service.dart';
import '../widgets/custom_input.dart';
import '../widgets/gender_selector.dart';
import '../widgets/result_card.dart';
import '../services/bmi_storage.dart';
import '../widgets/history_card.dart';
import '../widgets/weight_unit_selector.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final weightController = TextEditingController();
  final heightController = TextEditingController();
  final ageController = TextEditingController();

  String selectedGender = 'Male';
  String weightUnit = 'kg';
  double bmi = 0;
  String status = '';
  String idealWeight = '';
  final List<BMIRecord> history = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await BMIStorage.loadHistory();
    setState(() {
      history.clear();
      history.addAll(data);
    });
  }

  Future<void> _save() async {
    await BMIStorage.saveHistory(history);
  }

  void _handleUnitChange(String newUnit) {
    if (weightUnit == newUnit) return;

    String cleanWeightText = weightController.text.replaceAll(',', '.').trim();
    double currentWeight = double.tryParse(cleanWeightText) ?? 0;

    if (currentWeight > 0) {
      double convertedWeight;
      if (newUnit == 'lbs') {
        convertedWeight = currentWeight / 0.45359237;
      } else {
        convertedWeight = currentWeight * 0.45359237;
      }
      weightController.text = convertedWeight.toStringAsFixed(1);
    }

    setState(() {
      weightUnit = newUnit;
    });
  }

  void calculateBMI() {
    String weightText = weightController.text.replaceAll(',', '.').trim();
    String heightText = heightController.text.replaceAll(',', '.').trim();

    double weight = double.tryParse(weightText) ?? 0;
    double height = double.tryParse(heightText) ?? 0;
    final l10n = AppLocalizations.of(context)!;

    if (weight <= 0 || height <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.validInputError),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    double weightInKg = (weightUnit == 'lbs') ? weight * 0.45359237 : weight;

    FocusScope.of(context).unfocus();

    final result = BMIService.calculateBMI(weight: weightInKg, height: height);
    final newStatus = BMIService.getStatus(result);

    setState(() {
      bmi = result;
      status = newStatus;
      idealWeight = BMIService.getIdealWeight(height, selectedGender);
      history.insert(
        0,
        BMIRecord(bmi: result, status: newStatus, date: DateTime.now()),
      );
      if (history.length > 20) history.removeLast();
    });
    _save();
  }

  void clearHistory() {
    setState(() {
      history.clear();
      bmi = 0;
      status = '';
      idealWeight = '';
    });
    _save();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEEF2FF), Color(0xFFE0F2FE), Color(0xFFF0F9FF)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(l10n),
                const SizedBox(height: 25),
                _inputCard(l10n),
                const SizedBox(height: 20),
                if (bmi != 0) _resultCard(),
                const SizedBox(height: 20),
                if (history.isNotEmpty) _chartCard(),
                const SizedBox(height: 20),
                if (history.isNotEmpty)
                  HistoryCard(history: history, onClearHistory: clearHistory),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(AppLocalizations l10n) {
    return Column(
      children: [
        const Icon(Icons.fitness_center, size: 90, color: AppColors.primary),
        const SizedBox(height: 10),
        const Text(
          "ZyntraFit",
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w900,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.healthDashboard,
          style: const TextStyle(color: Color(0xFF6B7280)),
        ),
      ],
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _inputCard(AppLocalizations l10n) {
    return _card(
      child: Column(
        children: [
          Text(
            l10n.bodyData,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: CustomInput(
                  hint: l10n.weightHint,
                  controller: weightController,
                  unit: weightUnit,
                ),
              ),
              const SizedBox(width: 10),
              WeightUnitSelector(
                value: weightUnit,
                onChanged: (v) => _handleUnitChange(v!),
              ),
            ],
          ),
          CustomInput(hint: l10n.heightHint, controller: heightController),
          CustomInput(hint: l10n.ageHint, controller: ageController),
          GenderSelector(
            selectedGender: selectedGender,
            onChanged: (v) => setState(() => selectedGender = v),
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: calculateBMI,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              minimumSize: const Size(double.infinity, 58),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: Text(
              l10n.calculateBmi,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _resultCard() => _card(
    child: ResultCard(
      bmi: bmi,
      status: status,
      idealWeight: idealWeight,
      statusColor: BMIService.getStatusColor(bmi),
      weightUnit: weightUnit,
    ),
  );

  Widget _chartCard() => _card(child: BMIChart(history: history));
}
