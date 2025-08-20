import 'package:cms/data/models/firebase_notifications_model.dart';
import 'package:cms/domain/repositories/firebase_notificatrion_repository.dart';
import 'package:cms/domain/request/firebase_notification_request.dart';
import 'package:flutter/material.dart';

class FirebaseNotificationProvider extends ChangeNotifier {
  final FirebaseNotificationRepository firebaseNotificationRepository;

  FirebaseNotificationProvider({required this.firebaseNotificationRepository});

  Future<FirebaseNotificationDtos?> sendNotification(
      FirebaseNotificationRequest firebaseRequest) async {
    try {
      final response = await firebaseNotificationRepository
          .sendNotification(firebaseRequest);
      notifyListeners();
      return response;
    } catch (e) {}
    return null;
  }
}
