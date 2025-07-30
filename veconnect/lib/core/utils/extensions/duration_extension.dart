part of 'extensions.dart';

extension DurationExt on Duration {
  String formatWeekAndDay() {
    int weeks = inDays ~/ 7;
    int days = inDays % 7;
    return '${weeks > 0 ? '$weeks ' : '0w '}${days > 0 ? '$days days' : ''}';
  }
}
