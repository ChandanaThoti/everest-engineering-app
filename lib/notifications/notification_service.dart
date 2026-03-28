import 'package:everest_engineering/main.dart';
import 'package:everest_engineering/widgets/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  // ignore: non_constant_identifier_names
  static final login_notify = FlutterLocalNotificationsPlugin();
  static Future<void> setup() async {
    tzdata.initializeTimeZones();
    await login_notify
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    await login_notify
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions();

    AndroidInitializationSettings androidSettings =
        const AndroidInitializationSettings('@mipmap/ic_launcher');
    final IOSInitializationSettings iosSetting = IOSInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    final initSettings = InitializationSettings(
      iOS: iosSetting,
      android: androidSettings,
    );
    // ignore: use_build_context_synchronously
    await login_notify.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (response.payload != null) {
          if (response.payload == "home") {
            localNavigation(response.payload!);
          } else {
            scheduleNavigation(response.payload!);
          }
        }
      },
    );
  }

  static void showLocalNotification(String userName) async {
    const iosNotificatonDetail = DarwinNotificationDetails();
    const androidNotificationDetail = AndroidNotificationDetails(
      'main_channel',
      'Main Channel',
      channelDescription: 'Scheduled notifications channel',
      importance: Importance.max,
      priority: Priority.high,
    );

    const notificationDetails = NotificationDetails(
      iOS: iosNotificatonDetail,
      android: androidNotificationDetail,
    );
    await login_notify.show(
      id: 0,
      title: "Login Successful",
      body: "Welcome Back $userName",
      notificationDetails: notificationDetails,
      payload: 'home',
    );
  }

  static Future<void> scheduleNotification({
    required DateTime scheduledTime,
  }) async {
    const iosNotificatonDetail = DarwinNotificationDetails();
    const notificationDetails = NotificationDetails(iOS: iosNotificatonDetail);
    await login_notify.zonedSchedule(
      id: 1,
      title: "Reminder",
      body: "Your reminder for Profile screen",
      scheduledDate: tz.TZDateTime.from(scheduledTime, tz.local),
      notificationDetails: notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: "profile",
    );
  }

  static Future<bool> pendingNotifications() async {
    final p = await login_notify.pendingNotificationRequests();
    final isPending = p.any((element) => element.id == 1);
    return isPending;
  }

  static void localNavigation(String payload) {
    navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (context) => TabState(payload: payload, index: 0),
      ),
    );
  }

  static void scheduleNavigation(String payload) {
    navigatorKey.currentState?.push(
      MaterialPageRoute<void>(
        builder: (context) => TabState(payload: payload, index: 1),
      ),
    );
  }
}
