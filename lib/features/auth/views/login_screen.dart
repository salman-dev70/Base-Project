import 'dart:developer';
import 'dart:io';

import 'package:base_project_flutter_getx/common/routes/route_names.dart';
import 'package:base_project_flutter_getx/network/request/auth_request_body.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/utils/CustomColors.dart';
import '../../../common/utils/dimens.dart';
import '../../../common/utils/string_path.dart';
import '../../../common/utils/string_resources.dart';
import '../../../common/utils/utils.dart';
import '../../../common/widgets/button_widget.dart';
import '../../../common/widgets/text_form_widget.dart';
import '../../../network/data_manager/data_manager.dart';
import '../../../network/status/api_request_status.dart';
import '../controller/login_controller.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class LoginScreen extends StatelessWidget {
  final controller = Get.find<LoginController>();

  LoginScreen({super.key});
  //
  @override
  Widget build(BuildContext context) {
    log('login screen');
    return SafeArea(
        child: Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: Dimens.d70,
            ),
            Center(
              child: Text(
                StringsResource.strWelcomeBack,
                style: const TextStyle(
                    color: CustomColors.primaryColor,
                    fontFamily: 'Poppins',
                    fontSize: Dimens.d26,
                    fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(
              height: Dimens.d5,
            ),
            const Center(
              child: Text(
                StringsResource.strPleaseLoginToContinue,
                style: TextStyle(
                    color: Colors.black,
                    fontFamily: 'Poppins',
                    fontSize: Dimens.d12,
                    fontWeight: FontWeight.w500),
              ),
            ),
            Obx(() {
              return TextFormWidget(
                tecField: controller.iCodeController.value,
                leadingIcon: StringPath.pathLogoImage,
                textHint: StringsResource.strHintPassword,
                topPadding: Dimens.d20,
                rightPadding: Dimens.d20,
                leftPadding: Dimens.d20,
                errorMessage: controller.iCodeError.value,
              );
            }),
            Obx(() {
              return TextFormWidget(
                tecField: controller.passwordController.value,
                leadingIcon: StringPath.pathLogoImage,
                trailingIcon: controller.showPassword.value
                    ? StringPath.pathLogoImage
                    : StringPath.pathLogoImage,
                textHint: StringsResource.strHintPassword,
                topPadding: Dimens.d10,
                rightPadding: Dimens.d20,
                leftPadding: Dimens.d20,
                errorMessage: controller.passwordError.value,
                obscureText: !controller.showPassword.value,
                onTap: () {
                  controller.showPassword.value =
                      !controller.showPassword.value;
                },
              );
            }),
            Padding(
              padding: const EdgeInsets.only(right: Dimens.d20, top: Dimens.d5),
              child: Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () {
                    // Get.toNamed(RouteNames.findAccountScreen);
                  },
                  child: const Text(
                    StringsResource.strForgotPassword,
                    style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: Dimens.d13,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: Dimens.d20,
            ),
            Obx(() {
              final status = controller.apiRequestStatus.value;

              if (status is ApiRequestStatusLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: CustomColors.primaryColor,
                  ),
                ); // Show a loading indicator
              } else if (status is ApiRequestStatusSuccess) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  controller.loading.value = false;
                  Get.snackbar(
                    'Success',
                    'Logged in successfully!',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                  );
                });
                return Container(); // Success state handled separately
              } else if (status is ApiRequestStatusFailure) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  controller.loading.value = false;
                  Get.snackbar(
                    status.errorCode.toString(),
                    status.errorMessage,
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                });
                return Container(); // Failure state handled separately
              }
              return !controller.loading.value
                  ? ButtonWidget(
                      onTap: () {
                        // Trigger validation when the button is tapped
                        controller.validateInputs();

                        // Check if there are any validation errors
                        if (controller.iCodeError.value == null &&
                            controller.passwordError.value == null) {
                          // Proceed with the API call or next steps
                          var signInBody = AuthRequestBody(
                              iCode: controller.iCodeController.value.text,
                              password:
                                  controller.passwordController.value.text);
                          controller.getAuthData(signInBody);
                          Get.to(RouteNames.homeScreen);
                        } else {
                          // Show error messages or focus on the field with the error
                          controller.loading.value = false;
                        }
                      },
                      btnText: StringsResource.strLogin,
                      leftPadding: Dimens.d20,
                      rightPadding: Dimens.d20,
                    )
                  : Container();
            }),
            SizedBox(
              height: Dimens.d50,
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: Dimens.d20,
                right: Dimens.d20,
              ),
              child: Row(
                children: [
                  // Left Divider using Expanded to take available width
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Colors.black,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8.0), // Add some space around the text
                    child: Text(
                      StringsResource.strYouCanConnect,
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: "Inter",
                      ),
                    ),
                  ),
                  // Right Divider using Expanded to take available width
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: () {},
                  child: Image.asset(
                    StringPath.pathLogoImage,
                    height: 50,
                    width: 50,
                  ),
                ),
                if (Platform.isIOS)
                  InkWell(
                    onTap: () async {},
                    child: Image.asset(
                      StringPath.pathLogoImage,
                      height: 50,
                      width: 50,
                    ),
                  ),
                InkWell(
                  onTap: () {},
                  child: Image.asset(
                    StringPath.pathLogoImage,
                    height: 50,
                    width: 50,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 50,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(StringsResource.strDontHaveAnAccount,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                    )),
                SizedBox(
                  width: 2,
                ),
                InkWell(
                  onTap: () {
                    controller.clearFields();
                    //Get.toNamed(RouteNames.signUpScreen);
                  },
                  child: Text(
                    StringsResource.strSignup,
                    style: TextStyle(
                      color: CustomColors.primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    ));
  }
}
