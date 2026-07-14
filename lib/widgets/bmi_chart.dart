import 'package:flutter/material.dart';
import '../models/bmi_record.dart';
import '../constants/app_colors.dart';
import 'package:fl_chart/fl_chart.dart';

class BMIChart extends StatelessWidget {
  final List<BMIRecord> history;

  const BMIChart({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) return const SizedBox();

    final spots = history.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.bmi);
    }).toList();

    double minY = history.map((e) => e.bmi).reduce((a, b) => a < b ? a : b);
    double maxY = history.map((e) => e.bmi).reduce((a, b) => a > b ? a : b);

    if (minY == maxY) {
      minY -= 2;
      maxY += 2;
    }

    return Container(
      height: 240,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: LineChart(
        LineChartData(
          minY: minY.clamp(10, 40),
          maxY: maxY.clamp(10, 40),
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              barWidth: 3.5,
              color: AppColors.primary,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  return FlDotCirclePainter(
                    radius: 4,
                    color: AppColors.primary,
                    strokeWidth: 2,
                    strokeColor: Colors.white,
                  );
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.primary.withValues(alpha: 0.15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
