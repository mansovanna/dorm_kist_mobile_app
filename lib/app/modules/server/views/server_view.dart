import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/server_controller.dart';

class ServerView extends GetView<ServerController> {
  const ServerView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ServerView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ServerView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
