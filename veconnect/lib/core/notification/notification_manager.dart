import 'dart:async';
import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:veconnect/core/logger/logger.dart';
import 'package:veconnect/core/notification/notification_config.dart';
import 'package:timezone/timezone.dart' as tz;
import 'notification_data.dart';

abstract class NotificationManager {
  static const idNotificationReminder = 9999;

  StreamController<NotificationResponse?> get notificationStreamAction;

  /// Initialized Notification Manager Class
  Future<void> setupNotification();

  /// Show Notification basic
  Future<void> showNotification(NotificationData notificationData);

  /// Get list pending notification request from os
  Future<List<PendingNotificationRequest>> getAllNotificationInOs();

  /// Check request permission for android
  Future<bool> requestPermissionForAndroid();

  /// Check request permission for ios
  Future<void> requestPermissionApp();

  /// Show notification for schedule exact time
  Future<void> zonedScheduleNotification(NotificationData notificationData);

  Future<void> removeNotification(NotificationData notificationData);

}

class NotificationManagerImpl extends NotificationManager {
  bool _notificationsEnabled = false;

  static final StreamController<NotificationResponse?> _streamController =
      StreamController.broadcast();

  @override
  StreamController<NotificationResponse?> get notificationStreamAction =>
      _streamController;

  static final FlutterLocalNotificationsPlugin
      _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();


  @override
  Future<void> setupNotification() async {
    const androidInitializationSetting = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInitializationSetting = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const initSettings = InitializationSettings(
        android: androidInitializationSetting, iOS: iosInitializationSetting);
    await _flutterLocalNotificationsPlugin.initialize(initSettings,
        onDidReceiveNotificationResponse:
            (NotificationResponse notificationResponse) {
      switch (notificationResponse.notificationResponseType) {
        case NotificationResponseType.selectedNotification:
          _streamController.add(notificationResponse);
          break;
        case NotificationResponseType.selectedNotificationAction:
          _streamController.add(notificationResponse);
          break;
      }
    });
  }

  @override
  Future<List<PendingNotificationRequest>> getAllNotificationInOs() async {
    return await _flutterLocalNotificationsPlugin.pendingNotificationRequests();
  }

  @override
  Future<bool> requestPermissionForAndroid() async {
    return await _flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>()
            ?.areNotificationsEnabled() ??
        false;
  }

  @override
  Future<void> requestPermissionApp() async {
    if (Platform.isIOS) {
      final bool? result = await _flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          );
      _notificationsEnabled = result ?? false;
    } else if (Platform.isAndroid) {
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
          _flutterLocalNotificationsPlugin
              .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin>();

      final bool? grantedNotificationPermission =
          await androidImplementation?.requestNotificationsPermission();
      await androidImplementation?.requestExactAlarmsPermission();
      _notificationsEnabled = grantedNotificationPermission ?? false;
    }
  }

  @override
  Future<void> showNotification(NotificationData notificationData) async {
    if (_notificationsEnabled) {
      AndroidNotificationDetails androidNotificationDetails =
          const AndroidNotificationDetails(NotificationConfig.groupChannelId,
              NotificationConfig.groupChannelName,
              channelDescription: NotificationConfig.groupChannelDescription,
              importance: Importance.max,
              priority: Priority.high,
              ticker: 'ticker');
      NotificationDetails notificationDetails =
          NotificationDetails(android: androidNotificationDetails);
      await _flutterLocalNotificationsPlugin.show(notificationData.id ?? 0,
          notificationData.title, notificationData.content, notificationDetails,
          payload: 'item x');
    } else {
      LogUtils.getInstance.e('Can request notification permission');
    }
  }

  @override
  Future<void> zonedScheduleNotification(
      NotificationData notificationData) async {
    final tzDateTime = tz.TZDateTime.from(
      notificationData.timeNotification ?? DateTime.now(),
      tz.local,
    );

    await _flutterLocalNotificationsPlugin.zonedSchedule(
      notificationData.id ?? 0,
      notificationData.title,
      notificationData.content,
      tzDateTime,
      const NotificationDetails(
        android: AndroidNotificationDetails(NotificationConfig.groupChannelId,
            NotificationConfig.groupChannelName,
            channelDescription: NotificationConfig.groupChannelDescription,
            importance: Importance.high),
        iOS: DarwinNotificationDetails(presentSound: true),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }


  @override
  Future<void> removeNotification(NotificationData notificationData) async {
    if (notificationData.id == null) {
      LogUtils.getInstance.e('Id Notification is Null');
      return;
    }
    _flutterLocalNotificationsPlugin.cancel(notificationData.id!);
  }
}
