import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationUtil {
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  int index = 1;

  // 初始化通知插件
  Future<void> init() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('app_icon');
    final InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);
    await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  // 显示通知
  void showSimpleNotification(String title, String val, [String payload='']) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          '00001',
          '蜂谷科技',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );

    await flutterLocalNotificationsPlugin.show(
      index++,
      title,
      val,
      platformChannelSpecifics,
      payload: payload
    );
  }

  void showFailOnGoing(String title, String val, [String payload='']) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          '00002',
          '蜂谷科技',
          importance: Importance.low,     // 🔇 静默，不弹窗不响铃
          priority: Priority.low,
          ongoing: true, // 常驻通知
          autoCancel: false, // 不自动取消
        );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );

    await flutterLocalNotificationsPlugin.show(
      0,
      title,
      val,
      platformChannelSpecifics,
      payload: payload
    );
  }
}
