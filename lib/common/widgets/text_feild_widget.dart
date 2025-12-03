import 'package:flutter/material.dart';

import '../utils/CustomColors.dart';
import '../utils/dimens.dart';

/*
This File is Created by Faizan Saeed on 5/1/2025
All rights are reserved for this project.
 */

class TextFieldWidget extends StatelessWidget {
  final String? textTitle;
  final String? textSubtitle;
  final String? leadingIcon;
  final String? trailingIcon;
  final double? leftPadding;
  final double? rightPadding;
  final Function()? onTap;
  TextFieldWidget({
    Key? key,
    this.textTitle,
    this.textSubtitle,
    this.leadingIcon,
    this.trailingIcon,
    this.onTap,
    this.leftPadding,
    this.rightPadding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        margin:
            EdgeInsets.only(left: leftPadding ?? 0, right: rightPadding ?? 0),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimens.d12),
            border: Border.all(color: CustomColors.primaryColor, width: 1.5)),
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
            if (leadingIcon == null)
              const SizedBox(
                width: Dimens.d10,
              ),
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.only(top: Dimens.d10, bottom: Dimens.d10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      textTitle ?? '',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: Dimens.d16,
                        color: Colors.black,
                      ),
                    ),
                    if (textSubtitle != null)
                      Text(
                        textSubtitle ?? '',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: Dimens.d12,
                          color: CustomColors.secondaryColor,
                        ),
                      )
                  ],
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
              )
          ],
        ),
      ),
    );
  }
}
