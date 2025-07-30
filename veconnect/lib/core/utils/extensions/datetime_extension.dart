part of 'extensions.dart';

extension DateTimeExt on DateTime {
  DateTime getNextWeekDatetime() {
    return add(const Duration(days: 7));
  }

  DateTime appliedFromTimeStartDay() {
    return DateTime.utc(year, month, day, 0, 0);
  }

  String getWeekDayName() {
    return DateFormat('E').format(this);
  }

  String getFormatStoryTime() {
    // Define the format
    DateFormat dateFormat = DateFormat('yyyy/MM/dd EEEE');
    // Format and return the date
    return dateFormat.format(this);
  }
}