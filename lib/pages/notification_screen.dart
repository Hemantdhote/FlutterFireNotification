import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  static const String route = '/notification-screen';

  @override
  Widget build(BuildContext context) {
    final message =
        ModalRoute.of(context)?.settings.arguments as RemoteMessage?;
    return Scaffold(
      appBar: AppBar(title: const Text("push notifications")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message?.notification?.title ?? "No title"),
            Text(message?.notification?.body ?? "No body"),
          ],
        ),
      ),
    );
  }
}
