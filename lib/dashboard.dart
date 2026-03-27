import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shorts_videos/home_screen.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          IconButton(
              onPressed: () {
                Get.to(() => const HomeScreen());
              },
              icon: const Text("Shorts Videos"))
        ],
      ),
    );
  }
}
