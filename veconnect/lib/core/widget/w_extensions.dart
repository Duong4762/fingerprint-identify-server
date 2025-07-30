import 'package:flutter/material.dart';
import 'package:veconnect/gen/app_size.dart';

/// Rounded Rectangle default
RoundedRectangleBorder roundRecTopBotRightBorder() => const RoundedRectangleBorder(
  borderRadius: BorderRadius.only(
    topRight: Radius.circular(AppSize.size16),
    bottomRight: Radius.circular(AppSize.size16),
  ),
);