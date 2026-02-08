import 'package:flutter/material.dart';
import 'package:ecommerce/app/app.dart';
import 'package:ecommerce/app/controllers/auth_controller.dart';
import 'package:ecommerce/core/services/network_caller.dart';
import 'package:get/get.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize network client with SSL certificate override for development
  NetworkCaller.init();

  // Initialize auth controller early
  Get.put(AuthController());
  await Get.find<AuthController>().loadUserData();

  runApp(const Artisanat());
}
