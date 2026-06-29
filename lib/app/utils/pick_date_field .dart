// ignore_for_file: file_names

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:date_picker_plus/date_picker_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class PickDateField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;

  const PickDateField({
    super.key,
    required this.controller,
    required this.label,
    this.hintText = 'dd/mm/yyyy',
    this.errorText,
    this.onChanged,
    this.validator,
  });
  Future<void> _selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePickerDialog(
      context: context,
      minDate: DateTime(2025, 1, 1),
      maxDate: DateTime(2050, 12, 31),
      currentDate: DateTime.now(),

      theme: DatePickerPlusTheme(
        daysPickerTheme: DaysPickerTheme(
          daysOfTheWeekTheme: const DaysOfTheWeekTheme(
            textStyle: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: 14,
            ),
          ),
          cellsPadding: const EdgeInsets.all(6),
          enabledCellsTextStyle: const TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.w300,
          ),
          selectedCellTextStyle: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w300,
          ),
          selectedCellDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            gradient: const LinearGradient(
              end: Alignment.centerLeft,
              begin: Alignment.centerRight,
              colors: [
                Color.fromARGB(255, 251, 79, 80),
                Color.fromARGB(255, 253, 28, 33),
              ],
            ),
          ),
        ),
        headerTheme: HeaderTheme(
          headerPadding: const EdgeInsets.all(14),
          centerLeadingDate: false,
          leadingDateTextStyle: const TextStyle(
            fontSize: 20,
            color: Colors.black,
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.grey[300]!, width: 2),
            ),
          ),
          forwardButtonDecoration: ShapeDecoration(
            gradient: const LinearGradient(
              end: Alignment.centerLeft,
              begin: Alignment.centerRight,
              colors: [
                Color.fromARGB(255, 251, 79, 80),
                Color.fromARGB(255, 253, 28, 33),
              ],
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          forwardButtonHeight: 30,
          forwardButtonWidth: 38,
          forwardArrowWidget: const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 20,
            color: Colors.white,
          ),
          backwardButtonDecoration: ShapeDecoration(
            gradient: const LinearGradient(
              end: Alignment.centerLeft,
              begin: Alignment.centerRight,
              colors: [
                Color.fromARGB(255, 251, 79, 80),
                Color.fromARGB(255, 253, 28, 33),
              ],
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          backwardButtonHeight: 30,
          backwardButtonWidth: 38,
          backwardArrowWidget: const Icon(
            Icons.arrow_back_ios_rounded,
            size: 20,
            color: Colors.white,
          ),
          arrowButtonsSpace: 16,
        ),
      ),
    );

    if (pickedDate != null) {
      final value =
          "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";

      controller.text = value;
      onChanged?.call(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.kantumruyPro(
            fontSize: 16,
            color: AppColors.successDark2Color,
          ),
        ),

        const SizedBox(height: 6),

        TextFormField(
          controller: controller,
          readOnly: true,
          onTap: () => _selectDate(context),
          onChanged: onChanged,
          style: GoogleFonts.poppins(
            color: AppColors.successDark2Color,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          cursorColor: AppColors.successDark2Color,
          decoration: InputDecoration(
            filled: true,
            fillColor: (errorText!.isEmpty)
                ? Colors.grey[100]
                : AppColors.danger.withOpacity(0.1),
            hintText: 'dd/mm/yyyy',
            hintStyle: GoogleFonts.poppins(color: Colors.grey[500]),
            prefixIcon: Padding(
              padding: const EdgeInsets.all(10),
              child: SvgPicture.string(
                AppIconsSvg.dateIcon,
                colorFilter: const ColorFilter.mode(
                  AppColors.successDark2Color,
                  BlendMode.srcIn,
                ),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 10,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.transparent),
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
          validator: validator,
        ),
      ],
    );
  }
}
