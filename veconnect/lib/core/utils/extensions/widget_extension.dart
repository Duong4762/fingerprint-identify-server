part of 'extensions.dart';

extension WidgetExt on Widget {
  Padding paddingOnly({
    double left = 0.0,
    double top = 0.0,
    double right = 0.0,
    double bottom = 0.0,
    Key? key,
  }) =>
      Padding(
        key: key,
        padding: EdgeInsets.only(top: top, left: left, bottom: bottom, right: right),
        child: this,
      );

  Widget padding([EdgeInsets value = const EdgeInsets.all(AppSize.size16)]) => Padding(
        padding: value,
        child: this,
      );

  Widget paddingAll({double value = 0, Key? key}) => Padding(
        padding: EdgeInsets.all(value),
        child: this,
      );

  Padding paddingLTRB(
    double left,
    double top,
    double right,
    double bottom, {
    Key? key,
  }) =>
      Padding(
        key: key,
        padding: EdgeInsets.fromLTRB(left, top, right, bottom),
        child: this,
      );

  Padding paddingFromViewPadding(
    ViewPadding padding,
    double devicePixelRatio, {
    Key? key,
  }) =>
      Padding(
        key: key,
        padding: EdgeInsets.fromViewPadding(padding, devicePixelRatio),
        child: this,
      );

  Padding paddingSymmetric({double vertical = 0.0, double horizontal = 0.0, Key? key}) => Padding(
        key: key,
        padding: EdgeInsets.symmetric(
          vertical: vertical,
          horizontal: horizontal,
        ),
        child: this,
      );

  Widget cornerRadius(BorderRadiusGeometry radius) {
    return ClipRRect(
      borderRadius: radius,
      child: this,
    );
  }

  Widget align([AlignmentGeometry alignment = Alignment.center]) {
    return Align(
      alignment: alignment,
      child: this,
    );
  }

  Widget widthSize({Size size = Size.infinite}) {
    return SizedBox(
      width: size.width,
      height: size.height,
      child: this,
    );
  }

  Widget background(Color color) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
      ),
      child: this,
    );
  }

  Widget roundRectColor(Color color,
      {Size size = Size.zero, EdgeInsets padding = EdgeInsets.zero, double radius = AppSize.size12}) {
    return Container(
      width: size.width,
      height: size.height,
      padding: padding,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(radius)),
      child: this,
    );
  }

  Widget expanded({int flex = 1}) => Expanded(
        flex: flex,
        child: this,
      );
}
