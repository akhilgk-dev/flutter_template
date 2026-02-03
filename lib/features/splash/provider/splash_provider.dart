import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

final splashProvider = Provider((ref) {
  Timer(const Duration(seconds: 3), () {
    Get.offAllNamed(AppRoutes.bottomNav);
  });
});
