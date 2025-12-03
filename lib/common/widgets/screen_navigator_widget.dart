import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/CustomColors.dart';
import '../utils/dimens.dart';
import '../utils/string_path.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class ScreenNavigatorWidget extends StatelessWidget {
  final bool screenOneCompleted;
  final bool screenTwoCompleted;
  final bool screenThreeCompleted;

  const ScreenNavigatorWidget({
    Key? key,
    this.screenOneCompleted = false,
    this.screenTwoCompleted = false,
    this.screenThreeCompleted = false,
  }) : super(key: key);

  // Helper method to build individual circle widgets
  Widget _buildCircle({
    required bool isCompleted,
    required String text,
    required bool showCheckImage,
  }) {
    return Container(
      height: Dimens.d30,
      width: Dimens.d30,
      decoration: BoxDecoration(
        color: isCompleted
            ? CustomColors.blue // Blue background for active/completed state
            : CustomColors.white, // White background for inactive state
        borderRadius: BorderRadius.circular(Dimens.d50),
        border: Border.all(
          color: CustomColors.blue,
          width: 1.5,
        ),
      ),
      child: Center(
        child: showCheckImage
            ? Image.asset(
                StringPath.pathLogoImage,
                height: Dimens.d20,
              )
            : Text(
                text,
                style: TextStyle(
                  color: isCompleted
                      ? CustomColors.white // White text for active state
                      : CustomColors.blue, // Blue text for inactive state
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Dimens.d200,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Circle 1: Screen One
          _buildCircle(
            isCompleted: !screenOneCompleted,
            text: '1',
            showCheckImage: screenOneCompleted,
          ),

          Expanded(
            child: Container(
              height: 1,
              color: CustomColors.blue,
            ),
          ),

          // Circle 2: Screen Two
          _buildCircle(
            isCompleted: !screenTwoCompleted && screenOneCompleted,
            text: '2',
            showCheckImage: screenTwoCompleted,
          ),

          Expanded(
            child: Container(
              height: 1,
              color: CustomColors.blue,
            ),
          ),

          // Circle 3: Screen Three
          _buildCircle(
            isCompleted: !screenThreeCompleted && screenTwoCompleted,
            text: '3',
            showCheckImage: screenThreeCompleted,
          ),
        ],
      ),
    );
  }
}
