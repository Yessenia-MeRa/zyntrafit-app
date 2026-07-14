import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class WeightUnitSelector extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;

  const WeightUnitSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.primary),
          dropdownColor: Colors.white,
          alignment: Alignment.center,
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          selectedItemBuilder: (BuildContext context) {
            return ['kg', 'lbs'].map((String val) {
              return Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  val.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }).toList();
          },
          items: ['kg', 'lbs'].map((String val) {
            return DropdownMenuItem<String>(
              value: val,
              child: Text(
                val.toUpperCase(),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
