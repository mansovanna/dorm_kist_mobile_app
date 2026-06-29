import 'package:app_school_dorm/app/constant/app_colors.dart';
import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: size.width,
      height: Get.height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                if ((image ?? '').isNotEmpty && image != 'null')
                  CircleAvatar(
                    radius: size.width * 0.12,
                    backgroundColor: AppColors.successDark2Color,
                    child: CircleAvatar(
                      radius: size.width * 0.11,
                      backgroundColor: Colors.white,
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
                              color: AppColors.successDark2Color,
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
                    backgroundColor: AppColors.successDark2Color,
                    radius: size.width * 0.12,
                    child: CircleAvatar(
                      radius: size.width * 0.11,
                      backgroundColor: Colors.white,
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

                // Block Text------------------
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.hanuman(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                        color: AppColors.successDark2Color,
                      ),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(size.width),
                        color: Colors.green.withOpacity(0.3),
                        border: Border.all(width: 1, color: Colors.green),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 15,
                        ),
                        child: Row(
                          children: [
                            SvgPicture.string(
                              AppIconsSvg.userFille,
                              width: 18,
                              height: 18,
                              colorFilter: ColorFilter.mode(
                                AppColors.successDark2Color,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              bio,
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: AppColors.successDark2Color,
                              ),
                            ),
                            const SizedBox(width: 5),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Divider(height: 0),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: Row(
              children: [
                SvgPicture.string(
                  AppIconsSvg.emailFille,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    AppColors.successDark2Color,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  email,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.successDark2Color,
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 0),
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 20, top: 10),
            child: Row(
              children: [
                SvgPicture.string(
                  AppIconsSvg.callIcon,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    AppColors.successDark2Color,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  phoneNumber,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.successDark2Color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
