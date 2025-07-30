class AppConstant {
  static const emptyString = '';
  static const forwardSlash = '/';
  static const channelId = 'myAppChannelId';
  static const channelName = 'myAppChannelName';
  static const appName = "Plant Buddy AI";
  static const otpLength = 4;

  static const regexValidateEmail = r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
  static const regexPhoneNumber = r'(^(?:[+0]9)?[0-9]{10,12}$)';
  static const regexUsername = '[a-zA-Z0-9]';
  //r'^
  //   (?=.*[A-Z])       // should contain at least one upper case
  //   (?=.*[a-z])       // should contain at least one lower case
  //   (?=.*?[0-9])      // should contain at least one digit
  //   (?=.*?[!@#\$&*~]) // should contain at least one Special character
  //   .{8,}             // Must be at least 8 characters in length
  // $
  static const regexValidatePassword = r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
}

class DateFormatConstant {
  static const formatYearMonDay = 'yyyy/MM/dd';
}
