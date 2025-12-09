import 'package:flutter/cupertino.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

@immutable
abstract class ApiRequestStatus {
  const ApiRequestStatus();
}

class InitialApiRequestStatus extends ApiRequestStatus {
  const InitialApiRequestStatus();
}

class ApiRequestStatusLoading extends ApiRequestStatus {}

class ApiRequestStatusSuccess extends ApiRequestStatus {
  const ApiRequestStatusSuccess();
}

class ApiRequestStatusFailure extends ApiRequestStatus {
  final int? errorCode;
  final String errorMessage;

  const ApiRequestStatusFailure({this.errorCode, this.errorMessage = ''});
}
