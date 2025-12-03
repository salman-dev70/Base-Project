import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class BottomSheetController extends GetxController {
  // RxInt to track selected option
  RxInt selectedOption = 0.obs;

  // Function to update selected option
  void setSelectedOption(int value) {
    selectedOption.value = value;
  }

  void reset() {
    selectedOption.value = 0; // Reset to default value
  }
}
