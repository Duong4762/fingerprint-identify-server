part of 'extensions.dart';
extension ColorExt on Color {
  ColorFilter colorFilter() {
    return ColorFilter.mode(this, BlendMode.srcIn);
  }
}
