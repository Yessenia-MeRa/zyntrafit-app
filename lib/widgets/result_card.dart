import 'package:flutter/material.dart';

class ResultCard extends StatefulWidget {
  final double bmi;
  final String status;
  final String idealWeight;
  final Color statusColor;
  final String weightUnit;

  const ResultCard({
    super.key,
    required this.bmi,
    required this.status,
    required this.idealWeight,
    required this.statusColor,
    required this.weightUnit,
  });

  @override
  State<ResultCard> createState() => _ResultCardState();
}

class _ResultCardState extends State<ResultCard>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> fadeAnim;
  late Animation<double> scaleAnim;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    fadeAnim = CurvedAnimation(parent: controller, curve: Curves.easeIn);
    scaleAnim = CurvedAnimation(parent: controller, curve: Curves.easeOutBack);

    controller.forward();
  }

  @override
  void didUpdateWidget(covariant ResultCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.bmi != widget.bmi) {
      controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  String get bmiLabel {
    if (widget.bmi <= 0) return "0.0";
    return widget.bmi.toStringAsFixed(1);
  }

  String _getDynamicIdealWeight() {
    if (widget.weightUnit.toLowerCase() != 'lbs') {
      return widget.idealWeight;
    }

    try {
      final cleanText = widget.idealWeight
          .replaceAll('kg', '')
          .replaceAll('KG', '')
          .trim();
      final parts = cleanText.split('-');

      if (parts.length == 2) {
        final double minKg = double.parse(parts[0].trim());
        final double maxKg = double.parse(parts[1].trim());

        final double minLbs = minKg * 2.20462262;
        final double maxLbs = maxKg * 2.20462262;

        return "${minLbs.toStringAsFixed(1)} - ${maxLbs.toStringAsFixed(1)} lbs";
      }
    } catch (_) {}

    return widget.idealWeight;
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnim,
      child: ScaleTransition(
        scale: scaleAnim,
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 22,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              const Text(
                "YOUR BODY MASS INDEX (BMI)",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF9CA3AF),
                  letterSpacing: 1.2,
                ),
              ),

              const SizedBox(height: 4),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Row(
                  key: ValueKey(widget.bmi),
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      bmiLabel,
                      style: TextStyle(
                        fontSize: 62,
                        fontWeight: FontWeight.w900,
                        color: widget.statusColor,
                        letterSpacing: -1.5,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "BMI",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: widget.statusColor.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 6),

              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: widget.statusColor,
                  letterSpacing: 0.5,
                ),
                child: Text(widget.status.toUpperCase()),
              ),

              const SizedBox(height: 14),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "Ideal Weight Range: ${_getDynamicIdealWeight()}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF4B5563),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: (widget.bmi / 40).clamp(0.0, 1.0)),
                duration: const Duration(milliseconds: 700),
                builder: (context, value, _) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: LinearProgressIndicator(
                      minHeight: 12,
                      value: value,
                      backgroundColor: const Color(0xFFE5E7EB),
                      valueColor: AlwaysStoppedAnimation(widget.statusColor),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
