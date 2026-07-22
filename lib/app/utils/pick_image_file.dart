import 'dart:io';

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class PickImageFile extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;
  final String? errorText;
  final bool isRequired;
  final Widget? prefixIcon;
  final Widget? suffix;
  final ValueChanged<File?>? onChanged;
  final String? Function(String?)? validator;

  const PickImageFile({
    super.key,
    required this.controller,
    required this.label,
    this.hintText = 'ជ្រើសរើសរូបភាព',
    this.errorText = '',
    this.isRequired = false,
    this.prefixIcon,
    this.suffix,
    this.onChanged,
    this.validator,
  });

  @override
  State<PickImageFile> createState() => _PickImageFileState();
}

class _PickImageFileState extends State<PickImageFile> {
  File? selectedFile;

  final picker = ImagePicker();

  Future<void> pickFromGallery() async {
    final XFile? file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    _setFile(file);
  }

  Future<void> pickFromCamera() async {
    final XFile? file = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    _setFile(file);
  }

  void _setFile(XFile? file) {
    if (file == null) return;

    setState(() {
      selectedFile = File(file.path);
      widget.controller.text = file.path;
    });

    widget.onChanged?.call(selectedFile);
  }

  void _showPickerOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Gallery
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    pickFromGallery();
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.photo_library,
                          size: 32,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text("Gallery"),
                    ],
                  ),
                ),

                // Camera
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    pickFromCamera();
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 32,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text("Camera"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: widget.label,
            children: [
              if (widget.isRequired)
                TextSpan(
                  text: ' *',
                  style: GoogleFonts.kantumruyPro(
                    color: AppColors.danger,
                    fontSize: 16,
                  ),
                ),
            ],
          ),
          style: GoogleFonts.kantumruyPro(
            fontSize: 16,
            color: AppColors.successDark2Color,
          ),
        ),

        const SizedBox(height: 5),

        InkWell(
          onTap: _showPickerOptions,
          borderRadius: BorderRadius.circular(12),
          child: Builder(
            builder: (context) {
              final error = widget.validator?.call(widget.controller.text);

              return InputDecorator(
                decoration: InputDecoration(
                  prefixIcon: widget.prefixIcon,
                  suffix: widget.suffix,
                  filled: true,
                  fillColor: (error == null)
                      ? Colors.grey[100]
                      : AppColors.danger.withValues(alpha: 0.1),

                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 15,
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

                  errorText: error,
                ),

                child: Text(
                  widget.controller.text.isEmpty
                      ? widget.hintText
                      : widget.controller.text.split('/').last,
                  style: GoogleFonts.kantumruyPro(
                    color: widget.controller.text.isEmpty
                        ? Colors.grey[500]
                        : AppColors.successDark2Color,
                    fontSize: 18,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
