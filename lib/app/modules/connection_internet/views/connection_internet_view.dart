import 'package:app_school_dorm/app/constant/app_icons_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../controllers/connection_internet_controller.dart';

class ConnectionInternetView extends GetView<ConnectionInternetController> {
  const ConnectionInternetView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.string(
                  AppIconsSvg.WifiIcon,
                  width: 150,
                  height: 150,
                  colorFilter: const ColorFilter.mode(
                    Colors.deepOrange,
                    BlendMode.srcIn,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'No Internet Connection',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Please check your network connection and try again.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),

                const SizedBox(height: 30),

                // ElevatedButton.icon(
                //   onPressed: () {
                //     // controller.checkConnection();
                //   },
                //   icon: const Icon(Icons.refresh),
                //   label: const Text('Retry'),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
