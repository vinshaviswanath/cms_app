import 'package:cms/data/data_sources/firebase_notifications_datasource.dart';
import 'package:cms/data/models/firebase_notifications_model.dart';
import 'package:cms/domain/repositories/firebase_notificatrion_repository.dart';
import 'package:cms/domain/request/firebase_notification_request.dart';

class FirebaseNotificationRepositoryImpl
    implements FirebaseNotificationRepository {
  final FirebaseNotificationsDataSource firebaseNotificationsDataSource;

  FirebaseNotificationRepositoryImpl(this.firebaseNotificationsDataSource);

  @override
  Future<FirebaseNotificationDtos?> sendNotification(
      FirebaseNotificationRequest firebaseRequest) {
    return firebaseNotificationsDataSource.sendNotification(firebaseRequest);
  }
}
