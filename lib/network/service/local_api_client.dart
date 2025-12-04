import 'dart:convert';

import 'package:flutter/services.dart';

import '../../common/utils/utils.dart';
import '../response/main_response.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class LocalApiClient {
  static const _jsonDir = 'assets/json/';
  static const _jsonExtension = '.json';

  Future<MainResponse> mockApiCall(String file) async {
    final resourcePath = _jsonDir + file + _jsonExtension;
    // console(resourcePath);
    String data = await rootBundle.loadString(resourcePath);
    final jsonResult = json.decode(data);
    return MainResponse.fromJson(jsonResult);
  }
}
