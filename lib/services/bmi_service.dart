import 'package:flutter/material.dart';

class BMIService {
  /// BMI = kg / m²
  static double calculateBMI({required double weight, required double height}) {
    final meters = height / 100;

    if (meters <= 0) return 0;

    return weight / (meters * meters);
  }

  static String getStatus(double bmi) {
    if (bmi <= 0) return "Invalid";

    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  static Color getStatusColor(double bmi) {
    if (bmi < 18.5) return Colors.blue;
    if (bmi < 25) return Colors.green;
    if (bmi < 30) return Colors.orange;
    return Colors.red;
  }

  static String getIdealWeight(double height, String gender) {
    final h = height / 100;

    if (h <= 0) return "0 - 0 kg";

    final minBMI = gender == 'Male' ? 20.0 : 18.5;
    final maxBMI = gender == 'Male' ? 25.0 : 24.0;

    final min = minBMI * (h * h);
    final max = maxBMI * (h * h);

    return "${min.toStringAsFixed(1)} - ${max.toStringAsFixed(1)} kg";
  }

  static String getAdvice(double bmi) {
    if (bmi <= 0) return "Enter valid data";

    if (bmi < 18.5) {
      return "You are underweight. Consider improving nutrition 💪";
    } else if (bmi < 25) {
      return "Healthy weight. Keep it up ✅";
    } else if (bmi < 30) {
      return "Slightly overweight. More activity recommended 🏃";
    } else {
      return "High BMI. Lifestyle changes recommended ⚠️";
    }
  }

  static String getBMILevel(double bmi) {
    if (bmi <= 0) return "Unknown";

    if (bmi < 16) return "Severe Thinness";
    if (bmi < 18.5) return "Moderate Thinness";
    if (bmi < 25) return "Healthy";
    if (bmi < 30) return "Pre-Obesity";
    if (bmi < 35) return "Obesity Class I";
    if (bmi < 40) return "Obesity Class II";
    return "Obesity Class III";
  }
}
