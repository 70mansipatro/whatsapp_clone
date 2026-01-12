import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class NotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Call this after user login
  Future<void> init() async {
    await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Get FCM Token
    String? token = await _fcm.getToken();
    print("FCM Token: $token");

    if (token != null) {
      await _saveToken(token);
    }

    // Token refresh
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      _saveToken(newToken);
    });

    // Foreground notifications
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("🔔 Notification: ${message.notification?.title}");
    });
  }

  Future<void> _saveToken(String token) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    await _db.collection("users").doc(uid).update({
      "fcmToken": token,
    });
  }

  /// Send push notification to any user
  Future<void> sendNotification({
    required String receiverId,
    required String title,
    required String body,
  }) async {
    final userDoc = await _db.collection("users").doc(receiverId).get();
    final token = userDoc["fcmToken"];

    if (token == null) return;

    await _db.collection("notifications").add({
      "token": token,
      "title": title,
      "body": body,
      "time": FieldValue.serverTimestamp(),
    });
  }
}
