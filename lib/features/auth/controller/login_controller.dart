import 'dart:developer';

import 'package:base_project_flutter_getx/network/data_manager/data_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../common/utils/utils.dart' as app_utils;

import '../../../common/utils/constant_resource.dart';
import '../../../common/utils/local_pref.dart';
import '../../../common/utils/utils.dart';
import '../../../network/request/auth_request_body.dart';
import '../../../network/response/auth_response.dart';
import '../../../network/response/main_response.dart';
import '../../../network/status/api_request_status.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class LoginController extends GetxController {
  final DataManager dataManager;

  // Observables
  final apiRequestStatus = Rx<ApiRequestStatus>(InitialApiRequestStatus());
  final authResponse = Rx<AuthResponse?>(null);
  final isPref = false.obs;

  // Text controllers
  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;
  final iCodeController = TextEditingController().obs;
  final showPassword = false.obs;
  final loading = false.obs;
  // Validation error messages
  final iCodeError = Rx<String?>(null);
  final passwordError = Rx<String?>(null);

  LoginController({required this.dataManager});

  // Validate iCode and password
  void validateInputs() {
    iCodeError.value = validateField(iCodeController.value.text);
    passwordError.value = validatePassword(passwordController.value.text);
  }

  // Fetch Auth Data
  void getAuthData(AuthRequestBody signInBody) async {
    apiRequestStatus.value = ApiRequestStatusLoading();
    loading.value = true;
    try {
      await Future.delayed(Duration(seconds: ConstantResource.MOCK_API_DELAY));
      MainResponse mainResponse = await dataManager.signIn(signInBody);

      if (mainResponse.response.status) {
        loading.value = false;
        log('${mainResponse.response.status} ${mainResponse.response.message}: ${mainResponse.response.data?.authResponse}');
        authResponse.value = mainResponse.response.data?.authResponse;
        apiRequestStatus.value = const ApiRequestStatusSuccess();
      } else {
        log('${mainResponse.response.status} ${mainResponse.response.message}: ${mainResponse.response.data?.authResponse}');
        loading.value = false;
        apiRequestStatus.value = ApiRequestStatusFailure(
          errorCode: mainResponse.response.errorCode,
          errorMessage: mainResponse.response.message,
        );
      }
    } catch (e) {
      loading.value = false;
      apiRequestStatus.value = ApiRequestStatusFailure(
        errorMessage: e.toString(),
      );
    }
  }

  void clearFields() {
    // Clear text controllers
    iCodeController.value.clear();
    passwordController.value.clear();

    // Reset observables
    showPassword.value = false;
    iCodeError.value = null;
    passwordError.value = null;
    loading.value = false;

    // Reset API request status
    apiRequestStatus.value = InitialApiRequestStatus();

    // Clear any fetched authentication response
    authResponse.value = null;
  }
}
