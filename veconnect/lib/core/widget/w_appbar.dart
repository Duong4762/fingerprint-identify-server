import 'package:flutter/material.dart';
import 'package:veconnect/gen/app_size.dart';
import 'package:veconnect/generated/assets.gen.dart';
import 'package:veconnect/core/utils/theme_utils.dart';

class WAppBar extends AppBar {
  final String? titleStr;
  final VoidCallback? onPressedBack;
  final VoidCallback? onPressedSkip;
  final bool showSkipButton;
  final bool showColor;

  WAppBar({
    super.key,
    required this.titleStr,
    required this.onPressedBack,
    this.onPressedSkip,
    this.showSkipButton = false,
    this.showColor = false,
  }) : super(
    title: titleStr != null ? Text(titleStr) : null,
    backgroundColor: showColor == false ? Colors.white : Color(0xFFEDEDEF),
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    leading: IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: onPressedBack,
      hoverColor: Colors.transparent,
    ),
    actions: showSkipButton
        ? [
      TextButton(
        onPressed: onPressedSkip,
        child:  Text(
          "Skip",
          style: TextStyle(color: Palette.primaryColor, fontSize: AppSize.size16, fontWeight: FontWeight.bold),
        ),
      ),
    ]
        : null,
  );
}
