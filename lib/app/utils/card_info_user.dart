// ignore_for_file: unnecessary_string_interpolations

import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CardInfoUser extends StatelessWidget {
  final String? image;
  final String name;
  final String idCard;
  final String phoneNumber;
  final String title;
  const CardInfoUser({
    super.key,
    this.image,
    required this.name,
    required this.idCard,
    required this.phoneNumber,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [AppColors.successDark2Color, AppColors.successDarkColor],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                if (image != null)
                  CircleAvatar(
                    radius: size.width * 0.12,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: size.width * 0.11,
                      backgroundColor: AppColors.successDark2Color,
                      child: CachedNetworkImage(
                        imageUrl: image!,
                        imageBuilder: (context, imageProvider) => Container(
                          width: size.width * 0.2,
                          height: size.width * 0.2,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: imageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        placeholder: (context, url) =>
                            LoadingAnimationWidget.inkDrop(
                              color: Colors.white,
                              size: 50,
                            ),
                        errorWidget: (context, url, error) => CircleAvatar(
                          radius: size.width * 0.12,
                          backgroundColor: Colors.white,
                          child: const Icon(
                            Icons.error,
                            color: AppColors.danger,
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: size.width * 0.12,
                    child: Padding(
                      padding: const EdgeInsets.all(0.5),
                      child: CircleAvatar(
                        radius: size.width * 0.11,
                        backgroundColor: AppColors.successDark2Color,
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: ProfilePicture(
                            name: name,
                            radius: size.width,
                            fontsize: 40,
                          ),
                        ),
                      ),
                    ),
                  ),

                // Block Text
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "សួស្ដី! ${name}",
                      style: GoogleFonts.hanuman(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        SvgPicture.string(
                          AppIconsSvg.idCardIcon,
                          width: 18,
                          height: 18,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          "$idCard".toUpperCase(),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        SvgPicture.string(
                          AppIconsSvg.callIcon,
                          width: 18,
                          height: 18,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          "$phoneNumber".toUpperCase(),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            // -------------
            const SizedBox(height: 15),

            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 310),
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.moul(
                  fontSize: 20,
                  fontWeight: FontWeight.normal,
                  color: Colors.white,
                  shadows: const [
                    Shadow(
                      offset: Offset(2, 2),
                      blurRadius: 5,
                      color: AppColors.successDark2Color,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
