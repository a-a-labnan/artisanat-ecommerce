import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/core/services/network_caller.dart';
import 'package:ecommerce/core/models/network_response.dart';
import 'package:ecommerce/app/urls.dart';

class VerifyOtpController extends GetxController {
  final TextEditingController otpController = TextEditingController();

  bool _inProgress = false;
  String _errorMessage = '';
  String _email = '';

  bool get inProgress => _inProgress;
  String get errorMessage => _errorMessage;
  String get email => _email;

  void setEmail(String email) {
    _email = email;
  }

  Future<bool> verifyOtp() async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    Map<String, dynamic> requestBody = {
      'email': _email,
      'otp': otpController.text.trim(),
    };

    final NetworkResponse response = await NetworkCaller.postRequest(
      url: Urls.verifyOtp,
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

  Future<bool> resendOtp() async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    Map<String, dynamic> requestBody = {'email': _email};

    final NetworkResponse response = await NetworkCaller.postRequest(
      url: Urls.resendOtp,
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
    otpController.dispose();
    super.onClose();
  }
}
