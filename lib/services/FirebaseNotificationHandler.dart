import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class FirebaseNotificationHandler {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  /// Initialize Firebase Notifications
  static Future<void> init() async {
    await Firebase.initializeApp();

    await _requestPermission();

    _getFCMToken();

    _handleForeground();

    _handleBackground();

    _handleNotificationClick();
  }

  /// Notification Permission
  static Future<void> _requestPermission() async {
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    print("Notification Permission: ${settings.authorizationStatus}");
  }

  /// Get Device Token
  static Future<void> _getFCMToken() async {
    String? token = await _messaging.getToken();

    print("FCM TOKEN 👉 $token");

    /// Yahan backend API call karo
    /// sendTokenToServer(token);
  }

  /// Foreground Notification
  static void _handleForeground() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Foreground Notification Received");

      print("Title: ${message.notification?.title}");
      print("Body: ${message.notification?.body}");

    });
  }

  /// Background Message Handler
  static Future<void> backgroundHandler(RemoteMessage message) async {
    await Firebase.initializeApp();
    print("Background Message: ${message.messageId}");
  }

  static void _handleBackground() {
    FirebaseMessaging.onBackgroundMessage(backgroundHandler);
  }

  /// Notification Click Handler
  static void _handleNotificationClick() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("Notification Clicked");

      /// Navigation logic yahan likho
      /// example: open specific screen
    });
  }
}