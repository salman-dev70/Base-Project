import '../../../network/response/auth_response.dart';
import 'package:get/get.dart';

import '../../../network/status/api_request_status.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class LoginState {
  final Rx<ApiRequestStatus> apiRequestStatus;
  final Rx<AuthResponse?> authResponseModel;
  final RxBool isPref;

  LoginState({
    required this.apiRequestStatus,
    required this.authResponseModel,
    required this.isPref,
  });
}
