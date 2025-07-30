part of 'extensions.dart';

extension ScreenExt on BuildContext {
  double getScreenHeight() {
    return MediaQuery.sizeOf(this).height;
  }

  double getScreenWidth() {
    return MediaQuery.sizeOf(this).width;
  }

  double getPaddingStatusBar() {
    return MediaQuery.of(this).viewPadding.top;
  }

  double getPaddingBottomBar() {
    return MediaQuery.of(this).viewPadding.bottom;
  }

  EdgeInsets safeArea({double left = 0, double right = 0}) {
    return EdgeInsets.only(
      top: getPaddingStatusBar(),
      left: left,
      right: right,
      bottom: getPaddingBottomBar(),
    );
  }
}

extension PaddingExt on double {
  EdgeInsets paddingHorizontal() {
    return EdgeInsets.symmetric(horizontal: this);
  }

  EdgeInsets paddingVertical() {
    return EdgeInsets.symmetric(horizontal: this);
  }

  EdgeInsets paddingAll() {
    return EdgeInsets.all(this);
  }

  Gap gap() {
    return Gap(this);
  }
}
