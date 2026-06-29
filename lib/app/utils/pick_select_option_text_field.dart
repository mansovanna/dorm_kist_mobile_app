// ignore_for_file: unnecessary_string_interpolations

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PickSelectOptionTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final List<String> items;
  final String? errorText;
  final ValueChanged<String?>? onChanged;
  final String? Function(String?)? validator;
  final bool isRequired;
  final Widget? prefixIcon;
  final Widget? suffix;
  final String? hinText;

  const PickSelectOptionTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.items,
    this.errorText,
    this.onChanged,
    this.validator,
    this.isRequired = false,
    this.prefixIcon,
    this.suffix,
    this.hinText = '-- Please select --',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            children: [
              if (isRequired)
                TextSpan(
                  text: ' *',
                  style: GoogleFonts.kantumruyPro(color: AppColors.danger),
                ),
            ],
          ),
          style: GoogleFonts.kantumruyPro(
            fontSize: 16,
            color: AppColors.successDark2Color,
          ),
        ),
        const SizedBox(height: 5),

        DropdownButtonFormField<String>(
          initialValue: items.contains(controller.text)
              ? controller.text
              : null,

          onChanged: (value) {
            controller.text = value ?? '';
            onChanged?.call(value);
          },

          validator: validator,

          icon: suffix ?? const Icon(Icons.keyboard_arrow_down),

          style: GoogleFonts.poppins(
            color: AppColors.successDark2Color,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),

          decoration: InputDecoration(
            hintText: hinText,
            hintStyle: GoogleFonts.kantumruyPro(color: Colors.grey.shade300),
            prefixIcon: prefixIcon,
            filled: true,
            fillColor: (errorText?.isEmpty ?? true)
                ? Colors.grey[100]
                : AppColors.danger.withOpacity(0.1),

            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 15,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.successDark2Color,
                width: 2,
              ),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),

            errorText: (errorText == null || errorText!.isEmpty)
                ? null
                : errorText,
          ),

          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item.toUpperCase(), style: GoogleFonts.poppins()),
            );
          }).toList(),
        ),
      ],
    );
  }
}
