import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CustomInput extends StatefulWidget {
  final String hint;
  final TextEditingController controller;
  final IconData? icon;
  final String? unit; 

  const CustomInput({
    super.key,
    required this.hint,
    required this.controller,
    this.icon,
    this.unit, 
  });

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  bool isFocused = false;


  String _getDynamicHint() {
    if (widget.hint.toLowerCase().contains('weight') || widget.hint.toLowerCase().contains('peso')) {
  
      String cleanHint = widget.hint
          .replaceAll('(kg)', '')
          .replaceAll('(KG)', '')
          .replaceAll('kg', '')
          .replaceAll('KG', '')
          .trim();
          

      if (widget.unit != null) {
        return "$cleanHint (${widget.unit!.toLowerCase()})";
      }
      return cleanHint;
    }
    return widget.hint;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Focus(
        onFocusChange: (focus) {
          setState(() => isFocused = focus);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isFocused
                  ? AppColors.primary.withValues(alpha: 0.6)
                  : const Color(0xFFE5E7EB),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: isFocused
                    ? AppColors.primary.withValues(alpha: 0.15)
                    : Colors.black.withValues(alpha: 0.04),
                blurRadius: isFocused ? 18 : 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: TextField(
            controller: widget.controller,
            keyboardType: TextInputType.number,
            style: const TextStyle(
              color: Color(0xFF111827),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            cursorColor: AppColors.primary,
            decoration: InputDecoration(
              prefixIcon: widget.icon != null
                  ? Icon(
                      widget.icon,
                      color: isFocused
                          ? AppColors.primary
                          : const Color(0xFF9CA3AF),
                    )
                  : null,
              hintText: _getDynamicHint(), 
              hintStyle: const TextStyle(
                color: Color(0xFF9CA3AF), 
              ),
              filled: true,
              fillColor: Colors.transparent,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 16,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
        ),
      ),
    );
  }
}