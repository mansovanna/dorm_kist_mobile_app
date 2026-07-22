import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PickTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;
  final bool isRequired;
  final TextInputType keyboardType;
  final Widget? prefixIcon;
  final Widget? suffix;
  final bool _isShowPass;
  const PickTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hintText = 'សូមបំពេញនៅទីនេះ!',
    this.errorText = '',
    this.onChanged,
    this.validator,
    this.isRequired = false,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffix,
    this._isShowPass = false,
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
              ?isRequired
                  ? null
                  : TextSpan(
                      text: '*',
                      style: GoogleFonts.kantumruyPro(
                        color: AppColors.danger,
                        fontSize: 16,
                      ),
                    ),
            ],
          ),
          style: GoogleFonts.kantumruyPro(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: AppColors.successDark2Color,
          ),
        ),
        const SizedBox(height: 5),
        TextFormField(
          obscureText: _isShowPass ? true : false,
          autocorrect: true,
          onTapOutside: (pointerDownEvent) {
            FocusScope.of(context).unfocus(); // Dismisses the keyboard
          },
          controller: controller,
          keyboardType: keyboardType,
          style: GoogleFonts.kantumruyPro(
            color: AppColors.successDark2Color,
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
          cursorColor: AppColors.successDark2Color,
          // 2. Style the outer container, borders, and hints
          decoration: InputDecoration(
            prefixIcon: prefixIcon,
            suffix: suffix,
            filled: true,
            fillColor: (errorText!.isEmpty)
                ? Colors.grey[100]
                : AppColors.danger.withValues(alpha: 0.1),
            hintText: hintText,
            hintStyle: GoogleFonts.kantumruyPro(
              color: Colors.grey[500],
              fontSize: 18,
            ),

            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 15,
            ),

            // Default border when the field is idle
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.transparent, width: 0),
            ),
            // Border when the user clicks into the field
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.successDark2Color,
                width: 2,
              ),
            ),
            // Border when validation fails
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
            errorText: (errorText == null || errorText!.isEmpty)
                ? null
                : errorText,
          ),
          validator: validator,
        ),
      ],
    );
  }
}
