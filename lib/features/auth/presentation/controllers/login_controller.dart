import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/core/services/network_caller.dart';
import 'package:ecommerce/core/models/network_response.dart';
import 'package:ecommerce/app/urls.dart';
import 'package:ecommerce/app/controllers/auth_controller.dart';
import 'package:ecommerce/features/shared/data/models/user_model.dart';

class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _inProgress = false;
  String _errorMessage = '';

  bool get inProgress => _inProgress;
  String get errorMessage => _errorMessage;

  Future<bool> login() async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    Map<String, dynamic> requestBody = {
      'email': emailController.text.trim(),
      'password': passwordController.text,
    };

    final NetworkResponse response = await NetworkCaller.postRequest(
      url: Urls.login,
      body: requestBody,
    );

    if (response.isSuccess) {
      _errorMessage = '';

      if (response.responseData != null &&
          response.responseData['data'] != null) {
        String token = response.responseData['data']['token'];
        UserModel user = UserModel.fromJson(
          response.responseData['data']['user'],
        );

        await Get.find<AuthController>().saveUserData(token, user);
        isSuccess = true;
      }
    } else {
      _errorMessage = response.errorMessage;
    }

    _inProgress = false;
    update();
    return isSuccess;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
