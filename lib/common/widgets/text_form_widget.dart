import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/CustomColors.dart';
import '../utils/dimens.dart';
import '../utils/string_path.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class TextFormWidget extends StatelessWidget {
  final TextEditingController? tecField;
  final String? textHint;
  final String? leadingIcon;
  final String? trailingIcon;
  final double? leftPadding;
  final double? rightPadding;
  final double? topPadding;
  final double? containerHeight;
  final String? errorMessage;
  final bool? obscureText;
  final Function()? onTap;

  TextFormWidget(
      {Key? key,
      this.tecField,
      this.textHint,
      this.leadingIcon,
      this.trailingIcon,
      this.leftPadding,
      this.rightPadding,
      this.topPadding,
      this.containerHeight,
      this.errorMessage,
      this.onTap,
      this.obscureText // Default to false
      })
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          height: containerHeight ?? Dimens.d50,
          margin: EdgeInsets.only(
              left: leftPadding ?? Dimens.d0,
              right: rightPadding ?? Dimens.d0,
              top: topPadding ?? Dimens.d0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimens.d12),
            border: Border.all(color: CustomColors.primaryColor, width: 1.5),
          ),
          child: Row(
            children: [
              if (leadingIcon != null)
                Padding(
                  padding: const EdgeInsets.all(Dimens.d10),
                  child: Image.asset(
                    leadingIcon ?? '',
                    height: Dimens.d24,
                    width: Dimens.d24,
                  ),
                ),
              if (leadingIcon == null) const SizedBox(width: Dimens.d10),
              Expanded(
                child: TextFormField(
                  controller: tecField,
                  obscureText: obscureText ?? false,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: textHint,
                    hintStyle: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: Dimens.d14,
                      color: CustomColors.secondaryColor,
                    ),
                  ),
                ),
              ),
              if (trailingIcon != null)
                GestureDetector(
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.all(Dimens.d10),
                    child: Image.asset(
                      trailingIcon ?? '',
                      height: Dimens.d24,
                      width: Dimens.d24,
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (errorMessage != null)
          Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.only(
                left: leftPadding ?? Dimens.d0,
                right: rightPadding ?? Dimens.d0,
                top: Dimens.d10),
            child: Row(
              children: [
                Image.asset(
                  StringPath.pathLogoImage,
                  height: Dimens.d15,
                  width: Dimens.d15,
                ),
                SizedBox(width: Dimens.d10),
                Expanded(
                  child: Text(
                    errorMessage ?? "",
                    style: const TextStyle(
                      color: CustomColors.red,
                      fontFamily: 'Poppins',
                      fontSize: Dimens.d12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
