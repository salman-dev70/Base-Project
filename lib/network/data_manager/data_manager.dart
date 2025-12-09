import 'package:dio/dio.dart';

import '../request/auth_request_body.dart';
import '../response/main_response.dart';
import '../response/response_model.dart';
import '../service/local_api_client.dart';
import 'data_manager_imp.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class DataManager extends DataManagerImp {
  late final LocalApiClient _localApiClient;

  DataManager({required LocalApiClient localApiClient}) {
    _localApiClient = localApiClient;
  }

  @override
  Future<MainResponse> signIn(AuthRequestBody signInBody) {
    return _localApiClient
        .mockApiCall('signin')
        .then((successResponse) => successResponse)
        .catchError((e) => _returnRunTimeTypeError(e));
  }

  @override
  Future<MainResponse> getBanners() async {
    return _localApiClient
        .mockApiCall('banner')
        .then((successResponse) => successResponse)
        .catchError((e) => _returnRunTimeTypeError(e));
  }

  @override
  Future<MainResponse> getCategories() async {
    return _localApiClient
        .mockApiCall('category')
        .then((successResponse) => successResponse)
        .catchError((e) => _returnRunTimeTypeError(e));
  }

  @override
  Future<MainResponse> getDeals() {
    return _localApiClient.mockApiCall('deals');
  }

  @override
  Future<MainResponse> getProducts() {
    return _localApiClient.mockApiCall('products');
  }

  @override
  Future<MainResponse> getProfile() {
    return _localApiClient.mockApiCall('profile');
  }

  MainResponse _returnRunTimeTypeError(e) {
    switch (e.runtimeType) {
      case DioException:
        return _errorHandling(e);
      default:
        return MainResponse(
            response: ResponseModel(status: false, message: e.toString()));
    }
  }

  MainResponse _errorHandling(DioException e) {
    final errorResponse = e.response;
    if (errorResponse?.data != null) {
      var jsonResponse = MainResponse.fromJson(errorResponse?.data);
      return MainResponse(
          response: ResponseModel(
              message: jsonResponse.response.message,
              status: jsonResponse.response.status,
              errorCode: errorResponse?.statusCode));
    } else {
      return MainResponse(
          response: ResponseModel(
              message: '',
              status: false,
              errorCode: errorResponse?.statusCode));
    }
  }
}
