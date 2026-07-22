import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CardInfoStaff extends StatelessWidget {
  final String? image;
  final String name;
  final String bio;
  final String phoneNumber;
  final String email;

  const CardInfoStaff({
    super.key,
    this.image,
    required this.name,
    required this.bio,
    required this.phoneNumber,
    required this.email,
  });

  // ---- Static / fixed size constants (no longer depends on MediaQuery) ----
  static const double _avatarOuterRadius = 50;
  static const double _avatarInnerRadius = 50;
  static const double _avatarImageSize = 90;

  static const double _noImageOuterRadius = 55;
  static const double _noImageInnerRadius = 48;
  static const double _noImagePlaceholderSize = 90;

  bool get hasImage {
    return image != null &&
        image!.trim().isNotEmpty &&
        image!.toLowerCase() != "null";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAvatar(),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.hanuman(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColors.successDark2Color,
                        ),
                      ),

                      const SizedBox(height: 10),

                      _buildRoleChip(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          _buildInfoRow(
            icon: AppIconsSvg.emailFille,
            text: email,
          ),

          const Divider(height: 1),

          _buildInfoRow(
            icon: AppIconsSvg.callIcon,
            text: phoneNumber,
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    if (hasImage) {
      return CircleAvatar(
        radius: _avatarOuterRadius,
        backgroundColor: AppColors.successDark2Color,
        child: CircleAvatar(
          radius: _avatarInnerRadius - 5,
          backgroundColor: Colors.white,
          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl: image!,
              width: _avatarImageSize,
              height: _avatarImageSize,
              fit: BoxFit.cover,
              placeholder: (context, url) =>
                  LoadingAnimationWidget.inkDrop(
                    color: AppColors.successDark2Color,
                    size: 25,
                  ),
              errorWidget: (context, url, error) => const Icon(
                Icons.person,
                color: AppColors.successDark2Color,
                size: 40,
              ),
            ),
          ),
        ),
      );
    }

    return CircleAvatar(
      radius: _noImageOuterRadius,
      backgroundColor: AppColors.successDark2Color,
      child: CircleAvatar(
        radius: _noImageInnerRadius,
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: ProfilePicture(
            name: name,
            radius: _noImagePlaceholderSize,
            fontsize: 40,
          ),
        ),
      ),
    );
  }

  Widget _buildRoleChip() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: .15),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: Colors.green,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.string(
            AppIconsSvg.userFille,
            width: 15,
            height: 15,
            colorFilter: const ColorFilter.mode(
              AppColors.successDark2Color,
              BlendMode.srcIn,
            ),
          ),

          const SizedBox(width: 6),

          Flexible(
            child: Text(
              bio,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: AppColors.successDark2Color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required String icon,
    required String text,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 12,
      ),
      child: Row(
        children: [
          SvgPicture.string(
            icon,
            width: 24,
            height: 24,
            colorFilter: const ColorFilter.mode(
              AppColors.successDark2Color,
              BlendMode.srcIn,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: AppColors.successDark2Color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}