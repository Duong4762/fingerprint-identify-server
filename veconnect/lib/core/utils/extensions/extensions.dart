import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:veconnect/gen/app_size.dart';
import 'package:veconnect/generated/l10n.dart';
import 'package:intl/intl.dart';

part 'color_extension.dart';

part 'datetime_extension.dart';

part 'duration_extension.dart';

part 'size_extension.dart';

part 'string_extension.dart';

part 'widget_extension.dart';

extension ContextExt on BuildContext {
  S getLocaleDelegate() {
    return S.of(this);
  }

  TextTheme getTextTheme() {
    return Theme.of(this).textTheme;
  }

  ColorScheme getColorScheme() {
    return Theme.of(this).colorScheme;
  }

  /// For Text style
  TextStyle? bodyMedium() => getTextTheme().bodyMedium;

  TextStyle? bodySmall() => getTextTheme().bodySmall;

  TextStyle? bodyLarge() => getTextTheme().bodyLarge;

  TextStyle? labelSmall() => getTextTheme().labelSmall;

  TextStyle? labelMedium() => getTextTheme().labelMedium;

  TextStyle? labelLarge() => getTextTheme().labelLarge;

  TextStyle? titleLarge() => getTextTheme().titleLarge;

  TextStyle? titleMedium() => getTextTheme().titleMedium;

  TextStyle? titleSmall() => getTextTheme().titleSmall;

  TextStyle? headlineSmall() => getTextTheme().headlineSmall;

  TextStyle? headlineMedium() => getTextTheme().headlineMedium;

  TextStyle? headlineLarge() => getTextTheme().headlineLarge;
}
extension ContextLoadingExt on BuildContext {
  static bool _isDialogShowing = false;

  void showLoadingDialog() {
    if (_isDialogShowing) return;
    _isDialogShowing = true;

    showDialog(
      context: this,
      barrierDismissible: false,
      useRootNavigator: true,
      barrierColor: const Color.fromARGB(51, 0, 0, 0),
      builder: (_) {
        return Stack(
          children: [
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
              child: Container(color: Colors.transparent),
            ),
            Center(
              child: Dialog(
                backgroundColor: Colors.transparent,
                elevation: 0,
                child: Image.asset(
                  'assets/gif/loading_anim.gif',
                  width: AppSize.size120,
                  height: AppSize.size120,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        );
      },
    ).then((_) {
      // Khi dialog bị pop thì reset flag
      _isDialogShowing = false;
    });
  }

  void hideLoadingDialog() {
    if (_isDialogShowing) {
      _isDialogShowing = false;
      if (Navigator.of(this, rootNavigator: true).canPop()) {
        Navigator.of(this, rootNavigator: true).pop();
      }
    }
  }
}

extension SnackBarExt on BuildContext {
  void showSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(SnackBar(content: Text(message)));
  }
}

extension ApplyIfNotNull<T> on T? {
  R? apply<R>(R Function(T) f) {
    // Local variable to allow automatic type promotion.  Also see:
    var self = this;
    return (self == null) ? null : f(self);
  }

  void withValidateNull({required Function(T? data) withNotNull, Function()? withNull}) {
    var self = this;
    if (self != null) {
      withNotNull.call(self);
    } else {
      withNull?.call();
    }
  }
}
