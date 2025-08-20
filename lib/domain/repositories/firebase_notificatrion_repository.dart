import 'package:cms/data/models/firebase_notifications_model.dart';
import 'package:cms/domain/request/firebase_notification_request.dart';

abstract class FirebaseNotificationRepository {
  Future<FirebaseNotificationDtos?> sendNotification(
      FirebaseNotificationRequest firebaseRequest);
}
