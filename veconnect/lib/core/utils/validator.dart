import 'package:veconnect/core/utils/constant.dart';
import 'package:veconnect/generated/l10n.dart';

class Validator {
  static String? validatePhoneNumber(String? phoneNumber) {
    if (phoneNumber == null || phoneNumber.isEmpty) {
      return S.current.errorFieldEmpty;
    } else {
      if (RegExp(AppConstant.regexPhoneNumber).hasMatch(phoneNumber)) {
        return null;
      } else {
        return S.current.errorPhoneNumberWrong;
      }
    }
  }

  static String? validateUsername(String? username) {
    if (username == null || username.isEmpty) {
      return S.current.errorFieldEmpty;
    } else {
      if (RegExp(AppConstant.regexUsername).hasMatch(username)) {
        return null;
      } else {
        return S.current.errorUsernameWrong;
      }
    }
  }

  static String? validateName(String? name) {
    if (name == null || name.isEmpty) {
      return S.current.errorFieldEmpty;
    } else {
      if (name.length < 50) { // may change
        return null;
      } else {
        return S.current.errorUsernameWrong;
      }
    }
  }

  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return S.current.errorFieldEmpty;
    } else {
      if (RegExp(AppConstant.regexValidateEmail).hasMatch(email)) {
        return null;
      } else {
        return S.current.errorEmailValid;
      }
    }
  }

  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return S.current.errorPasswordEmpty;
    } else {
      if (RegExp(AppConstant.regexValidatePassword).hasMatch(password)) {
        return null;
      } else {
        return S.current.errorPasswordWrong;
      }
    }
  }

  static String? validateConfirmPassword(String? password, String? origin) {
    if (password == null || password.isEmpty) {
      return S.current.errorPasswordEmpty;
    } else {
      if (password == origin) {
        return null;
      } else {
        return S.current.errorPasswordNotSame;
      }
    }
  }
}