import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/core/services/network_caller.dart';
import 'package:ecommerce/core/models/network_response.dart';
import 'package:ecommerce/app/urls.dart';

class SignUpController extends GetxController {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _inProgress = false;
  String _errorMessage = '';

  bool get inProgress => _inProgress;
  String get errorMessage => _errorMessage;

  Future<bool> signUp() async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    Map<String, dynamic> requestBody = {
      'first_name': firstNameController.text.trim(),
      'last_name': lastNameController.text.trim(),
      'email': emailController.text.trim(),
      'phone': phoneController.text.trim(),
      'city': cityController.text.trim(),
      'password': passwordController.text,
    };

    final NetworkResponse response = await NetworkCaller.postRequest(
      url: Urls.signUp,
      body: requestBody,
    );

    if (response.isSuccess) {
      _errorMessage = '';
      isSuccess = true;
    } else {
      _errorMessage = response.errorMessage;
    }

    _inProgress = false;
    update();
    return isSuccess;
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    cityController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
