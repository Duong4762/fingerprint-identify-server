// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `AI Botonist`
  String get aiBotonist {
    return Intl.message('AI Botonist', name: 'aiBotonist', desc: '', args: []);
  }

  /// `Add Plant`
  String get addPlant {
    return Intl.message('Add Plant', name: 'addPlant', desc: '', args: []);
  }

  /// `Add Reminder`
  String get addReminder {
    return Intl.message(
      'Add Reminder',
      name: 'addReminder',
      desc: '',
      args: [],
    );
  }

  /// `Add your first plant and start caring for it.`
  String get addYourFirstPlant {
    return Intl.message(
      'Add your first plant and start caring for it.',
      name: 'addYourFirstPlant',
      desc: '',
      args: [],
    );
  }

  /// `Plant Buddy AI`
  String get appName {
    return Intl.message('Plant Buddy AI', name: 'appName', desc: '', args: []);
  }

  /// `Ask Plant Expert`
  String get asKPlantExpert {
    return Intl.message(
      'Ask Plant Expert',
      name: 'asKPlantExpert',
      desc: '',
      args: [],
    );
  }

  /// `We are excited to announce a new feature coming soon! Our app uses AI to help users identify and care for plants, providing expert insights and personal plant management.`
  String get askExpertSubtitle {
    return Intl.message(
      'We are excited to announce a new feature coming soon! Our app uses AI to help users identify and care for plants, providing expert insights and personal plant management.',
      name: 'askExpertSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Try Premium Features 🌵`
  String get tryPreBannerTitle {
    return Intl.message(
      'Try Premium Features 🌵',
      name: 'tryPreBannerTitle',
      desc: '',
      args: [],
    );
  }

  /// `Claim your offer now and get unlimited recognition, health check and more`
  String get tryPreBannerSubtitle {
    return Intl.message(
      'Claim your offer now and get unlimited recognition, health check and more',
      name: 'tryPreBannerSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Get It`
  String get getItButton {
    return Intl.message('Get It', name: 'getItButton', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Diagnose`
  String get diagnose {
    return Intl.message('Diagnose', name: 'diagnose', desc: '', args: []);
  }

  /// `Dianthus`
  String get dianthus {
    return Intl.message('Dianthus', name: 'dianthus', desc: '', args: []);
  }

  /// `My Garden`
  String get myGarden {
    return Intl.message('My Garden', name: 'myGarden', desc: '', args: []);
  }

  /// `Ask Expert`
  String get askExpert {
    return Intl.message('Ask Expert', name: 'askExpert', desc: '', args: []);
  }

  /// `Light Meter`
  String get lightMeterCareTool {
    return Intl.message(
      'Light Meter',
      name: 'lightMeterCareTool',
      desc: '',
      args: [],
    );
  }

  /// `Reminders`
  String get reminderCareTool {
    return Intl.message(
      'Reminders',
      name: 'reminderCareTool',
      desc: '',
      args: [],
    );
  }

  /// `Carnation`
  String get carnation {
    return Intl.message('Carnation', name: 'carnation', desc: '', args: []);
  }

  /// `Check Your Plant`
  String get checkYourPlant {
    return Intl.message(
      'Check Your Plant',
      name: 'checkYourPlant',
      desc: '',
      args: [],
    );
  }

  /// `Common Problems`
  String get commonProblems {
    return Intl.message(
      'Common Problems',
      name: 'commonProblems',
      desc: '',
      args: [],
    );
  }

  /// `COMING SOON`
  String get comingSoon {
    return Intl.message('COMING SOON', name: 'comingSoon', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `By clicking Register, you agree to our`
  String get checkPolicy {
    return Intl.message(
      'By clicking Register, you agree to our',
      name: 'checkPolicy',
      desc: '',
      args: [],
    );
  }

  /// `If you didn’t receive a code? `
  String get checkHaveCode {
    return Intl.message(
      'If you didn’t receive a code? ',
      name: 'checkHaveCode',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continuee {
    return Intl.message('Continue', name: 'continuee', desc: '', args: []);
  }

  /// `Current Location`
  String get currentLocation {
    return Intl.message(
      'Current Location',
      name: 'currentLocation',
      desc: '',
      args: [],
    );
  }

  /// `Create account and choose favorite menu`
  String get createAccount {
    return Intl.message(
      'Create account and choose favorite menu',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `Create New Password`
  String get createNewPassword {
    return Intl.message(
      'Create New Password',
      name: 'createNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account? `
  String get dhaAccount {
    return Intl.message(
      'Don\'t have an account? ',
      name: 'dhaAccount',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Create your new password, so you can login to your account.`
  String get enterNewPasswordForAcc {
    return Intl.message(
      'Create your new password, so you can login to your account.',
      name: 'enterNewPasswordForAcc',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get errorEmailValid {
    return Intl.message(
      'Please enter a valid email',
      name: 'errorEmailValid',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the required information`
  String get errorFieldEmpty {
    return Intl.message(
      'Please enter the required information',
      name: 'errorFieldEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Name is too long`
  String get errorNameWrong {
    return Intl.message(
      'Name is too long',
      name: 'errorNameWrong',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a password`
  String get errorPasswordEmpty {
    return Intl.message(
      'Please enter a password',
      name: 'errorPasswordEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get errorPasswordNotSame {
    return Intl.message(
      'Passwords do not match',
      name: 'errorPasswordNotSame',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid password pattern`
  String get errorPasswordWrong {
    return Intl.message(
      'Please enter a valid password pattern',
      name: 'errorPasswordWrong',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid phone number`
  String get errorPhoneNumberWrong {
    return Intl.message(
      'Please enter a valid phone number',
      name: 'errorPhoneNumberWrong',
      desc: '',
      args: [],
    );
  }

  /// `Username cannot contain special characters`
  String get errorUsernameWrong {
    return Intl.message(
      'Username cannot contain special characters',
      name: 'errorUsernameWrong',
      desc: '',
      args: [],
    );
  }

  /// `Flowering Plants`
  String get floweringPlants {
    return Intl.message(
      'Flowering Plants',
      name: 'floweringPlants',
      desc: '',
      args: [],
    );
  }

  /// `Kalanchoe`
  String get kalanchoe {
    return Intl.message('Kalanchoe', name: 'kalanchoe', desc: '', args: []);
  }

  /// `My Plants`
  String get myPlants {
    return Intl.message('My Plants', name: 'myPlants', desc: '', args: []);
  }

  /// `Recognize a plant`
  String get recognisedPlantFeatureSubtitle {
    return Intl.message(
      'Recognize a plant',
      name: 'recognisedPlantFeatureSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Check your plant’s health`
  String get checkPlantFeatureSubtitle {
    return Intl.message(
      'Check your plant’s health',
      name: 'checkPlantFeatureSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Optimize watering for your plant`
  String get optimizeWateringFeatureSubtitle {
    return Intl.message(
      'Optimize watering for your plant',
      name: 'optimizeWateringFeatureSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Identify`
  String get identifyFeatureTitle {
    return Intl.message(
      'Identify',
      name: 'identifyFeatureTitle',
      desc: '',
      args: [],
    );
  }

  /// `Diagnose`
  String get diagnoseFeatureTitle {
    return Intl.message(
      'Diagnose',
      name: 'diagnoseFeatureTitle',
      desc: '',
      args: [],
    );
  }

  /// `Water Calculator`
  String get waterCalFeatureTitle {
    return Intl.message(
      'Water Calculator',
      name: 'waterCalFeatureTitle',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get fullName {
    return Intl.message('Name', name: 'fullName', desc: '', args: []);
  }

  /// `Get Started`
  String get getStarted {
    return Intl.message('Get Started', name: 'getStarted', desc: '', args: []);
  }

  /// `Get Treatment Advice`
  String get getTreatmentAdvice {
    return Intl.message(
      'Get Treatment Advice',
      name: 'getTreatmentAdvice',
      desc: '',
      args: [],
    );
  }

  /// `All Features`
  String get allFeatures {
    return Intl.message(
      'All Features',
      name: 'allFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Care Tools`
  String get careTools {
    return Intl.message('Care Tools', name: 'careTools', desc: '', args: []);
  }

  /// `Already have an account? `
  String get iAlreadyHaveAcc {
    return Intl.message(
      'Already have an account? ',
      name: 'iAlreadyHaveAcc',
      desc: '',
      args: [],
    );
  }

  /// `Let's sign you in`
  String get letUsSignYouIn {
    return Intl.message(
      'Let\'s sign you in',
      name: 'letUsSignYouIn',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Let's Go`
  String get letsGo {
    return Intl.message('Let\'s Go', name: 'letsGo', desc: '', args: []);
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `of`
  String get oof {
    return Intl.message('of', name: 'oof', desc: '', args: []);
  }

  /// `And help your plant stay healthy!`
  String get setUpOnboardingSubtitle {
    return Intl.message(
      'And help your plant stay healthy!',
      name: 'setUpOnboardingSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `About all the plants you see`
  String get informationOnboardingSubtitle {
    return Intl.message(
      'About all the plants you see',
      name: 'informationOnboardingSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Your personal plant care assistant`
  String get plantifyOnboardingSubtitle {
    return Intl.message(
      'Your personal plant care assistant',
      name: 'plantifyOnboardingSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Set up reminders`
  String get setUpOnboardingTitle {
    return Intl.message(
      'Set up reminders',
      name: 'setUpOnboardingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Get detailed information`
  String get informationOnboardingTitle {
    return Intl.message(
      'Get detailed information',
      name: 'informationOnboardingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Plantify`
  String get plantifyOnboardingTitle {
    return Intl.message(
      'Plantify',
      name: 'plantifyOnboardingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Or with`
  String get or {
    return Intl.message('Or with', name: 'or', desc: '', args: []);
  }

  /// `Please enter the code we just sent to email`
  String get otpVerificationContent {
    return Intl.message(
      'Please enter the code we just sent to email',
      name: 'otpVerificationContent',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Password Changed!`
  String get passwordChangedTitle {
    return Intl.message(
      'Password Changed!',
      name: 'passwordChangedTitle',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully, you can login again with a new password.`
  String get passwordChangedSubtitle {
    return Intl.message(
      'Password changed successfully, you can login again with a new password.',
      name: 'passwordChangedSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the verification code`
  String get pleaseEnterVerificationCode {
    return Intl.message(
      'Please enter the verification code',
      name: 'pleaseEnterVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Verification Email`
  String get pleaseEnterYourEmailToVerifyAcc {
    return Intl.message(
      'Verification Email',
      name: 'pleaseEnterYourEmailToVerifyAcc',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email, we will send verification code to your email.`
  String get pleaseEnterEmail {
    return Intl.message(
      'Please enter your email, we will send verification code to your email.',
      name: 'pleaseEnterEmail',
      desc: '',
      args: [],
    );
  }

  /// `Terms and Data policy`
  String get policy {
    return Intl.message(
      'Terms and Data policy',
      name: 'policy',
      desc: '',
      args: [],
    );
  }

  /// `Take photos, diagnose diseases, get care tips.`
  String get takePhotos {
    return Intl.message(
      'Take photos, diagnose diseases, get care tips.',
      name: 'takePhotos',
      desc: '',
      args: [],
    );
  }

  /// `Tap to add your first plant.`
  String get tapToAddYourFirstReminder {
    return Intl.message(
      'Tap to add your first plant.',
      name: 'tapToAddYourFirstReminder',
      desc: '',
      args: [],
    );
  }

  /// `Save Password`
  String get savePassword {
    return Intl.message(
      'Save Password',
      name: 'savePassword',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get signIn {
    return Intl.message('Sign In', name: 'signIn', desc: '', args: []);
  }

  /// `Sign in with password`
  String get signInWithPassword {
    return Intl.message(
      'Sign in with password',
      name: 'signInWithPassword',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Facebook`
  String get signInWithFacebook {
    return Intl.message(
      'Sign in with Facebook',
      name: 'signInWithFacebook',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Google`
  String get signInWithGoogle {
    return Intl.message(
      'Sign in with Google',
      name: 'signInWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with Apple`
  String get signInWithApple {
    return Intl.message(
      'Sign in with Apple',
      name: 'signInWithApple',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signUp {
    return Intl.message('Sign Up', name: 'signUp', desc: '', args: []);
  }

  /// `Sign to your account`
  String get signUpNow {
    return Intl.message(
      'Sign to your account',
      name: 'signUpNow',
      desc: '',
      args: [],
    );
  }

  /// `Select which contact details should we use to reset your password.`
  String get selectWhichContact {
    return Intl.message(
      'Select which contact details should we use to reset your password.',
      name: 'selectWhichContact',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get send {
    return Intl.message('Send', name: 'send', desc: '', args: []);
  }

  /// `Send to your email`
  String get sendToYourEmail {
    return Intl.message(
      'Send to your email',
      name: 'sendToYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Send to your phone`
  String get sendToYourPhone {
    return Intl.message(
      'Send to your phone',
      name: 'sendToYourPhone',
      desc: '',
      args: [],
    );
  }

  /// `See all >`
  String get seeAll {
    return Intl.message('See all >', name: 'seeAll', desc: '', args: []);
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Start`
  String get start {
    return Intl.message('Start', name: 'start', desc: '', args: []);
  }

  /// `Start Chat`
  String get startChat {
    return Intl.message('Start Chat', name: 'startChat', desc: '', args: []);
  }

  /// `Start Diagnosing`
  String get startDiagnosing {
    return Intl.message(
      'Start Diagnosing',
      name: 'startDiagnosing',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully created a password`
  String get successfullyCreatePassword {
    return Intl.message(
      'You have successfully created a password',
      name: 'successfullyCreatePassword',
      desc: '',
      args: [],
    );
  }

  /// `Succulents & Cacti`
  String get succulentsCacti {
    return Intl.message(
      'Succulents & Cacti',
      name: 'succulentsCacti',
      desc: '',
      args: [],
    );
  }

  /// `Reminders`
  String get reminders {
    return Intl.message('Reminders', name: 'reminders', desc: '', args: []);
  }

  /// `Reset Password`
  String get resetPassword {
    return Intl.message(
      'Reset Password',
      name: 'resetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Congratulation!`
  String get registerSuccessTitle {
    return Intl.message(
      'Congratulation!',
      name: 'registerSuccessTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your account is complete, please enjoy the best menu from us.`
  String get registerSuccessSubtitle {
    return Intl.message(
      'Your account is complete, please enjoy the best menu from us.',
      name: 'registerSuccessSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Resend`
  String get resend {
    return Intl.message('Resend', name: 'resend', desc: '', args: []);
  }

  /// `Username`
  String get userName {
    return Intl.message('Username', name: 'userName', desc: '', args: []);
  }

  /// `Welcome Back 👋`
  String get welcomeYouTo {
    return Intl.message(
      'Welcome Back 👋',
      name: 'welcomeYouTo',
      desc: '',
      args: [],
    );
  }

  /// `Connection lost, please try again later!`
  String get defaultErrorMessage {
    return Intl.message(
      'Connection lost, please try again later!',
      name: 'defaultErrorMessage',
      desc: '',
      args: [],
    );
  }

  /// `Unknown exception`
  String get unknownError {
    return Intl.message(
      'Unknown exception',
      name: 'unknownError',
      desc: '',
      args: [],
    );
  }

  /// `Please fill the form above!`
  String get pleaseFillTheFormAbove {
    return Intl.message(
      'Please fill the form above!',
      name: 'pleaseFillTheFormAbove',
      desc: '',
      args: [],
    );
  }

  /// `There is no plant`
  String get thereIsNoPlant {
    return Intl.message(
      'There is no plant',
      name: 'thereIsNoPlant',
      desc: '',
      args: [],
    );
  }

  /// `Unable to detect the plant. Please try retaking your photo again.`
  String get unableToDetectThePlant {
    return Intl.message(
      'Unable to detect the plant. Please try retaking your photo again.',
      name: 'unableToDetectThePlant',
      desc: '',
      args: [],
    );
  }

  /// `Retake Photo`
  String get retakePhoto {
    return Intl.message(
      'Retake Photo',
      name: 'retakePhoto',
      desc: '',
      args: [],
    );
  }

  /// `Temperature`
  String get temperature {
    return Intl.message('Temperature', name: 'temperature', desc: '', args: []);
  }

  /// `℃`
  String get tempC {
    return Intl.message('℃', name: 'tempC', desc: '', args: []);
  }

  /// `℉`
  String get tempF {
    return Intl.message('℉', name: 'tempF', desc: '', args: []);
  }

  /// `I don't know`
  String get iDontKnow {
    return Intl.message('I don\'t know', name: 'iDontKnow', desc: '', args: []);
  }

  /// `Pot's Diameter`
  String get potDiameter {
    return Intl.message(
      'Pot\'s Diameter',
      name: 'potDiameter',
      desc: '',
      args: [],
    );
  }

  /// `CM`
  String get centimeter {
    return Intl.message('CM', name: 'centimeter', desc: '', args: []);
  }

  /// `IN`
  String get inch {
    return Intl.message('IN', name: 'inch', desc: '', args: []);
  }

  /// `Location of your plant`
  String get locationPlant {
    return Intl.message(
      'Location of your plant',
      name: 'locationPlant',
      desc: '',
      args: [],
    );
  }

  /// `Indoor`
  String get indoor {
    return Intl.message('Indoor', name: 'indoor', desc: '', args: []);
  }

  /// `Outdoor`
  String get outdoor {
    return Intl.message('Outdoor', name: 'outdoor', desc: '', args: []);
  }

  /// `Humidity Level`
  String get humidityLevel {
    return Intl.message(
      'Humidity Level',
      name: 'humidityLevel',
      desc: '',
      args: [],
    );
  }

  /// `Low`
  String get low {
    return Intl.message('Low', name: 'low', desc: '', args: []);
  }

  /// `High`
  String get high {
    return Intl.message('High', name: 'high', desc: '', args: []);
  }

  /// `Medium`
  String get medium {
    return Intl.message('Medium', name: 'medium', desc: '', args: []);
  }

  /// `%`
  String get percent {
    return Intl.message('%', name: 'percent', desc: '', args: []);
  }

  /// `You have no plants`
  String get youHaveNoPlants {
    return Intl.message(
      'You have no plants',
      name: 'youHaveNoPlants',
      desc: '',
      args: [],
    );
  }

  /// `You have no reminders`
  String get youHaveNoReminders {
    return Intl.message(
      'You have no reminders',
      name: 'youHaveNoReminders',
      desc: '',
      args: [],
    );
  }

  /// `Scanning`
  String get scanning {
    return Intl.message('Scanning', name: 'scanning', desc: '', args: []);
  }

  /// `Cropper`
  String get cropper {
    return Intl.message('Cropper', name: 'cropper', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Your Favorites`
  String get yourFavorites {
    return Intl.message(
      'Your Favorites',
      name: 'yourFavorites',
      desc: '',
      args: [],
    );
  }

  /// `Personal Garden Management`
  String get personalGardenManagement {
    return Intl.message(
      'Personal Garden Management',
      name: 'personalGardenManagement',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Premium Package`
  String get premiumPackage {
    return Intl.message(
      'Premium Package',
      name: 'premiumPackage',
      desc: '',
      args: [],
    );
  }

  /// `Log Out`
  String get logOut {
    return Intl.message('Log Out', name: 'logOut', desc: '', args: []);
  }

  /// `Rose`
  String get rose {
    return Intl.message('Rose', name: 'rose', desc: '', args: []);
  }

  /// `Sign in via Facebook`
  String get signInViaFacebook {
    return Intl.message(
      'Sign in via Facebook',
      name: 'signInViaFacebook',
      desc: '',
      args: [],
    );
  }

  /// `Conditions`
  String get conditions {
    return Intl.message('Conditions', name: 'conditions', desc: '', args: []);
  }

  /// `Common Pests & Diseases`
  String get commonPestsDiseases {
    return Intl.message(
      'Common Pests & Diseases',
      name: 'commonPestsDiseases',
      desc: '',
      args: [],
    );
  }

  /// `FAQ`
  String get faq {
    return Intl.message('FAQ', name: 'faq', desc: '', args: []);
  }

  /// `Add To My Plants`
  String get addToMyPlants {
    return Intl.message(
      'Add To My Plants',
      name: 'addToMyPlants',
      desc: '',
      args: [],
    );
  }

  /// `Sunlight`
  String get sunlight {
    return Intl.message('Sunlight', name: 'sunlight', desc: '', args: []);
  }

  /// `Watering`
  String get watering {
    return Intl.message('Watering', name: 'watering', desc: '', args: []);
  }

  /// `Hardiness Zones`
  String get hardinessZones {
    return Intl.message(
      'Hardiness Zones',
      name: 'hardinessZones',
      desc: '',
      args: [],
    );
  }

  /// `Soil`
  String get soil {
    return Intl.message('Soil', name: 'soil', desc: '', args: []);
  }

  /// `Humidity`
  String get humidity {
    return Intl.message('Humidity', name: 'humidity', desc: '', args: []);
  }

  /// `Repotting`
  String get repotting {
    return Intl.message('Repotting', name: 'repotting', desc: '', args: []);
  }

  /// `Fertilizing`
  String get fertilizing {
    return Intl.message('Fertilizing', name: 'fertilizing', desc: '', args: []);
  }

  /// `15°C - 26°C`
  String get tempNumber {
    return Intl.message('15°C - 26°C', name: 'tempNumber', desc: '', args: []);
  }

  /// `Full sun`
  String get fullSun {
    return Intl.message('Full sun', name: 'fullSun', desc: '', args: []);
  }

  /// `Every 4-7 days`
  String get every47Days {
    return Intl.message(
      'Every 4-7 days',
      name: 'every47Days',
      desc: '',
      args: [],
    );
  }

  /// `Tropical`
  String get tropical {
    return Intl.message('Tropical', name: 'tropical', desc: '', args: []);
  }

  /// `Potting mix soil`
  String get pottingMixSoil {
    return Intl.message(
      'Potting mix soil',
      name: 'pottingMixSoil',
      desc: '',
      args: [],
    );
  }

  /// `40 - 60%`
  String get humidityNumber {
    return Intl.message('40 - 60%', name: 'humidityNumber', desc: '', args: []);
  }

  /// `Spring, Fall`
  String get springFall {
    return Intl.message('Spring, Fall', name: 'springFall', desc: '', args: []);
  }

  /// `Every 2 weeks`
  String get every2Weeks {
    return Intl.message(
      'Every 2 weeks',
      name: 'every2Weeks',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `Cosmos bipinnatus, commonly referred to as the garden cosmos, or Mexican aster, is a herbaceous plant native to the Americas. It's an annual flower that usually comes in pink, white, and purple colors. Each cup-shaped flowerhead has eight ray florets. The garden cosmos attracts bees and different butterflies, including the monarch butterfly. It's a great flower to add to your garden and brighten it up.`
  String get cosmosBipinnatus {
    return Intl.message(
      'Cosmos bipinnatus, commonly referred to as the garden cosmos, or Mexican aster, is a herbaceous plant native to the Americas. It\'s an annual flower that usually comes in pink, white, and purple colors. Each cup-shaped flowerhead has eight ray florets. The garden cosmos attracts bees and different butterflies, including the monarch butterfly. It\'s a great flower to add to your garden and brighten it up.',
      name: 'cosmosBipinnatus',
      desc: '',
      args: [],
    );
  }

  /// `Read Less`
  String get readLess {
    return Intl.message('Read Less', name: 'readLess', desc: '', args: []);
  }

  /// `Read More`
  String get readMore {
    return Intl.message('Read More', name: 'readMore', desc: '', args: []);
  }

  /// `Flowering`
  String get flowering {
    return Intl.message('Flowering', name: 'flowering', desc: '', args: []);
  }

  /// `Easy`
  String get easy {
    return Intl.message('Easy', name: 'easy', desc: '', args: []);
  }

  /// `Pet-Safe`
  String get petSafe {
    return Intl.message('Pet-Safe', name: 'petSafe', desc: '', args: []);
  }

  /// `How do you fertilize Flowering Plants?`
  String get howDoYouFertilizeFloweringPlants {
    return Intl.message(
      'How do you fertilize Flowering Plants?',
      name: 'howDoYouFertilizeFloweringPlants',
      desc: '',
      args: [],
    );
  }

  /// `Root rot is caused by overwatering, poor drainage, or fungal pathogens in the soil. It leads to rotting of the plant's roots, resulting in wilting, yellowing leaves, and eventual plant death.`
  String get rootRotIsCausedByOverwatering {
    return Intl.message(
      'Root rot is caused by overwatering, poor drainage, or fungal pathogens in the soil. It leads to rotting of the plant\'s roots, resulting in wilting, yellowing leaves, and eventual plant death.',
      name: 'rootRotIsCausedByOverwatering',
      desc: '',
      args: [],
    );
  }

  /// `How to care`
  String get howToCare {
    return Intl.message('How to care', name: 'howToCare', desc: '', args: []);
  }

  /// `Setting`
  String get setting {
    return Intl.message('Setting', name: 'setting', desc: '', args: []);
  }

  /// `General`
  String get general {
    return Intl.message('General', name: 'general', desc: '', args: []);
  }

  /// `Save Photos to Device`
  String get savePhotosToDevice {
    return Intl.message(
      'Save Photos to Device',
      name: 'savePhotosToDevice',
      desc: '',
      args: [],
    );
  }

  /// `Preferences`
  String get preferences {
    return Intl.message('Preferences', name: 'preferences', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Support`
  String get support {
    return Intl.message('Support', name: 'support', desc: '', args: []);
  }

  /// `Contact Us`
  String get contactUs {
    return Intl.message('Contact Us', name: 'contactUs', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Service`
  String get termsOfService {
    return Intl.message(
      'Terms of Service',
      name: 'termsOfService',
      desc: '',
      args: [],
    );
  }

  /// `Help Center`
  String get helpCenter {
    return Intl.message('Help Center', name: 'helpCenter', desc: '', args: []);
  }

  /// `Tell us how we can help 👋`
  String get tellUsHowWeCanHelp {
    return Intl.message(
      'Tell us how we can help 👋',
      name: 'tellUsHowWeCanHelp',
      desc: '',
      args: [],
    );
  }

  /// `Chapter are standing by for service & support!`
  String get chapterAreStandingByForServiceSupport {
    return Intl.message(
      'Chapter are standing by for service & support!',
      name: 'chapterAreStandingByForServiceSupport',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'vi'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
