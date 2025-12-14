import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationsService {
   final _firebaseMessaging = FirebaseMessaging.instance;
   initFCM()async{
     await _firebaseMessaging.requestPermission();
     final fcmToken = await _firebaseMessaging.getToken();
     print("FCM Token: $fcmToken");


     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message)async {
       print("Message:${message.notification?.title}");
     });

     FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
       print("Message:${message.notification?.title}");
     });

     // FirebaseMessaging.onBackgroundMessage((RemoteMessage message)async{
     //   print("Message:${message.notification?.title}");
     //   return Future<void>.value();
     // });

   }

}