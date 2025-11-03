import 'dart:ui';

import 'package:flutter/material.dart';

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
                  child:
                  Center(child: CircularProgressIndicator())
              ),
            ),
          ],
        );
      },
    ).then((_) {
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
extension VNTimeFormat on String{
  String toVnDateTimeString() {
    try {
      final dt = DateTime.parse(this);
      final vn = dt.toUtc().add(const Duration(hours: 7));

      String two(int n) => n.toString().padLeft(2, '0');
      return '${two(vn.hour)}:${two(vn.minute)}:${two(vn.second)} '
          '${two(vn.day)}-${two(vn.month)}-${vn.year}';
    } catch (_) {
      return '';
    }
  }
}