import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:template_app/routes/app_routes.dart';

class HomeScreenContent extends StatelessWidget {
  const HomeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Center(child: Text('Home Screen')),
        ElevatedButton(
          onPressed: () {
            Get.toNamed(AppRoutes.profile, arguments: 'sfds');
          },
          child: const Text('Press Me'),
        ),
      ],
    );
  }
}

// This file has been moved to `view/home_screen.dart` for better modularization.
