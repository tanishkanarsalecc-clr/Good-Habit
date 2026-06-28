import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {

  static final plugin =
  FlutterLocalNotificationsPlugin();

  static bool initialized =
  false;

  static Future init() async {

    if (initialized) {
      return;
    }

    const android =

    AndroidInitializationSettings(
      "@mipmap/ic_launcher",
    );

    const settings =

    InitializationSettings(
      android: android,
    );

    await plugin.initialize(
      settings,
    );

    await plugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    initialized = true;
  }

  static Future dailyReminder() async {

    const details =

    AndroidNotificationDetails(

      "habit_reminder",

      "Habit Reminder",

      importance:
      Importance.max,

      priority:
      Priority.high,

    );

    await plugin.show(

      10,

      "Good Habit 🌱",

      "Keep your streak alive today.",

      const NotificationDetails(

        android:
        details,

      ),

    );
  }

  static Future testNotification() async {

    await dailyReminder();
  }
}