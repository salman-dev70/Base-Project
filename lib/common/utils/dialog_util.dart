import 'package:base_project_flutter_getx/common/utils/string_path.dart';
import 'package:base_project_flutter_getx/features/auth/controller/bottom_sheet_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'CustomColors.dart';
import 'dimens.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this Base project.
 */
class DialogUtil {
  static Future<bool?> showAlertDialog({
    required BuildContext context,
    required String title,
    required String message,
    Function? onDismiss, // Optional callback for dismissal action
  }) async {
    // Show the dialog
    return await showDialog<bool>(
      barrierDismissible: true, // Allow dismiss when tapping outside
      context: context,
      useRootNavigator: false,
      builder: (BuildContext context) {
        // Dismiss the dialog after 3 seconds and call the callback if provided
        Future.delayed(Duration(seconds: 3), () {
          Navigator.pop(context); // Dismiss the dialog automatically
          if (onDismiss != null) {
            onDismiss(); // Call the callback method
          }
        });

        return AlertDialog(
          title: null,
          content: null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Dimens.d15),
          ),
          actions: <Widget>[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: Dimens.d20) +
                  const EdgeInsets.only(top: Dimens.d20, bottom: Dimens.d0),
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  Image.asset(StringPath.pathLogoImage,
                      height: 100, width: 100),
                  SizedBox(height: Dimens.d20),
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: Dimens.d20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center, // Center the text horizontally
                  ),
                  const SizedBox(height: Dimens.d10),
                  Text(
                    message,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: Dimens.d16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center, // Center the text horizontally
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  static Future<void> showBottomSheet({
    required BuildContext context,
    required String title,
    required String option1Text,
    required String option2Text,
    Function(int)? onOptionSelected,
  }) async {
    var controller = Get.put(BottomSheetController());
    // Show the bottom sheet
    await showModalBottomSheet<void>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(Dimens.d20),
          topRight: Radius.circular(Dimens.d20),
        ),
      ),
      isScrollControlled: true,
      builder: (BuildContext context) {
        return SizedBox(
          height: 200,
          child: Padding(
            padding: const EdgeInsets.all(Dimens.d20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title Text
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: Dimens.d20,
                    fontWeight: FontWeight.w500,
                    color: CustomColors.primaryColor,
                  ),
                ),
                SizedBox(height: 20),

                // First Option
                Obx(() {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(option1Text,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: Dimens.d16,
                            fontWeight: FontWeight.w500,
                            color: CustomColors.black,
                          )),
                      Radio<int>(
                        value: 1,
                        activeColor: CustomColors.primaryColor,
                        groupValue: controller.selectedOption.value,
                        onChanged: (value) {
                          if (value != null) {
                            controller.setSelectedOption(value);
                            if (onOptionSelected != null) {
                              onOptionSelected(1);
                            }
                          }
                        },
                      ),
                    ],
                  );
                }),

                // Second Option
                Obx(() {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(option2Text,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: Dimens.d16,
                            fontWeight: FontWeight.w500,
                            color: CustomColors.black,
                          )),
                      Radio<int>(
                        value: 2,
                        activeColor: CustomColors.primaryColor,
                        groupValue: controller.selectedOption.value,
                        onChanged: (value) {
                          if (value != null) {
                            controller.setSelectedOption(value);
                            if (onOptionSelected != null) {
                              onOptionSelected(2);
                            }
                          }
                        },
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        );
      },
    );

    // Reset the controller after the bottom sheet is dismissed
    controller.reset();
  }
}
