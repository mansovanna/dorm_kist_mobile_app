import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class PdfCached extends StatelessWidget {
  final String url;
  const PdfCached({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return PDF().cachedFromUrl(
      url,
      placeholder: (double progress) => Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              LoadingAnimationWidget.staggeredDotsWave(
                color: AppColors.successDark2Color,
                size: 25,
              ),
              Text(
                '$progress %',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
      errorWidget: (dynamic error) => Center(child: Text(error.toString())),
    );
  }
}
