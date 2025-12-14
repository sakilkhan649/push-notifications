import 'package:firebase1/views/homePage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'notifications_service/notifications_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final notificationsService = NotificationsService();
  await notificationsService.initFCM();
  FirebaseMessaging.onBackgroundMessage(handleBackgrounMassege);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Homepage());
  }
}

Future<void> handleBackgrounMassege(RemoteMessage messege) async {
  print("Message:${messege.notification?.title}");
}
