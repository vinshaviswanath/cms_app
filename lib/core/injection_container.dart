import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/data_sources/applied_leaves_datasource.dart';
import 'package:cms/data/data_sources/apply_leave_datasource.dart';
import 'package:cms/data/data_sources/attendance_approval_datasource.dart';
import 'package:cms/data/data_sources/attendance_list_datasource.dart';
import 'package:cms/data/data_sources/create_enquiry_datasource.dart';
import 'package:cms/data/data_sources/create_lead_datasource.dart';
import 'package:cms/data/data_sources/create_support_datasource.dart';
import 'package:cms/data/data_sources/fetch_Enquiry_datasource.dart';
import 'package:cms/data/data_sources/fetch_allonsite_datasource.dart';
import 'package:cms/data/data_sources/fetch_lead_datasource.dart';
import 'package:cms/data/data_sources/fetch_pendingonsite_datasource.dart';
import 'package:cms/data/data_sources/fetch_support_datasource.dart';
import 'package:cms/data/data_sources/file_upload_datasource.dart';
import 'package:cms/data/data_sources/firebase_notifications_datasource.dart';
import 'package:cms/data/data_sources/get_attendance_datasource.dart';
import 'package:cms/data/data_sources/holidays_list_datasource.dart';
import 'package:cms/data/data_sources/leave_balance_datasource.dart';
import 'package:cms/data/data_sources/login_datasource.dart';
import 'package:cms/data/data_sources/myscore_datasource.dart';
import 'package:cms/data/data_sources/onsite_datasource.dart';
import 'package:cms/data/data_sources/product_gallery_datasource.dart';
import 'package:cms/data/data_sources/products_datasource.dart';
import 'package:cms/data/data_sources/reset_password_datasource.dart';
import 'package:cms/data/data_sources/supportproduct_datasource.dart';
import 'package:cms/data/data_sources/teamscore_datasource.dart';
import 'package:cms/data/data_sources/token_refresh_datasource.dart';
import 'package:cms/data/repositories/applied_leave_repository_impl.dart';
import 'package:cms/data/repositories/apply_leave_repository_impl.dart';
import 'package:cms/data/repositories/attendance_approval_repository_impl.dart';
import 'package:cms/data/repositories/attendance_list_repository_impl.dart';
import 'package:cms/data/repositories/create_enquiry_repository_impl.dart';
import 'package:cms/data/repositories/create_leade_repository_impl.dart';
import 'package:cms/data/repositories/create_support_repository_impl.dart';
import 'package:cms/data/repositories/fetch_Enquiry_repository_impl.dart';
import 'package:cms/data/repositories/fetch_allonsite_repository_impl.dart';
import 'package:cms/data/repositories/fetch_lead_repository_impl.dart';
import 'package:cms/data/repositories/fetch_pendingonsite_repository_impl.dart';
import 'package:cms/data/repositories/fetch_support_repository_impl.dart';
import 'package:cms/data/repositories/firebase_notification_repositor_impl.dart';
import 'package:cms/data/repositories/holidayslist_repository_impl.dart';
import 'package:cms/data/repositories/leave_balance_repository_impl.dart';
import 'package:cms/data/repositories/login_repository_impl.dart';
import 'package:cms/data/repositories/myscore_repository_impl.dart';
import 'package:cms/data/repositories/onsite_repository_impl.dart';
import 'package:cms/data/repositories/product_gallery_repository_impl.dart';
import 'package:cms/data/repositories/reset_password_repository_impl.dart';
import 'package:cms/data/repositories/supportproduct_repository_impl.dart';
import 'package:cms/data/repositories/teamscore_repository_impl.dart';
import 'package:cms/data/repositories/tokenrefresh_repository_impl.dart';
import 'package:cms/domain/repositories/applied_leaves_repository.dart';
import 'package:cms/domain/repositories/apply_leave_repository.dart';
import 'package:cms/domain/repositories/attendance_approval_repository.dart';
import 'package:cms/domain/repositories/attendance_list_repository.dart';
import 'package:cms/domain/repositories/create_enquiry_repository.dart';
import 'package:cms/domain/repositories/create_lead_repository.dart';
import 'package:cms/domain/repositories/create_support_repository.dart';
import 'package:cms/domain/repositories/fetch_Enquiry_repositories.dart';
import 'package:cms/domain/repositories/fetch_allonsite_repository.dart';
import 'package:cms/domain/repositories/fetch_lead_repository.dart';
import 'package:cms/domain/repositories/fetch_pendingonsite_repositories.dart';
import 'package:cms/domain/repositories/fetch_support_repository.dart';
import 'package:cms/domain/repositories/file_upload_repository.dart';
import 'package:cms/domain/repositories/firebase_notificatrion_repository.dart';
import 'package:cms/domain/repositories/get_attendance_repository.dart';
import 'package:cms/domain/repositories/holidayslist_repository.dart';
import 'package:cms/domain/repositories/leave_balance_repository.dart';
import 'package:cms/domain/repositories/login_repository.dart';
import 'package:cms/domain/repositories/myscore_repository.dart';
import 'package:cms/domain/repositories/onsite_repository.dart';
import 'package:cms/domain/repositories/product_gallery_repository.dart';
import 'package:cms/domain/repositories/product_repository.dart';
import 'package:cms/domain/repositories/reset_password_repository.dart';
import 'package:cms/domain/repositories/supportproduct_repository.dart';
import 'package:cms/domain/repositories/teamscore_repository.dart';
import 'package:cms/domain/repositories/token_refresh_repository.dart';
import 'package:cms/presentation/logic/applied_leaves_provider.dart';
import 'package:cms/presentation/logic/apply_leave_provider.dart';
import 'package:cms/presentation/logic/attendance_approval_provider.dart';
import 'package:cms/presentation/logic/attendance_list_propvider.dart';
import 'package:cms/presentation/logic/create_enquiry_provider.dart';
import 'package:cms/presentation/logic/create_lead_provider.dart';
import 'package:cms/presentation/logic/create_support_provider.dart';
import 'package:cms/presentation/logic/fetch_Enquiry_provider.dart';
import 'package:cms/presentation/logic/fetch_allonsite_provider.dart';
import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:cms/presentation/logic/fetch_pendingonsite_provider.dart';
import 'package:cms/presentation/logic/fetch_support_provider.dart';
import 'package:cms/presentation/logic/firebase_notification_provider.dart';
import 'package:cms/presentation/logic/flile_upload_provider.dart';
import 'package:cms/presentation/logic/holidayslist_provider.dart';
import 'package:cms/presentation/logic/leave_balance_provider.dart';
import 'package:cms/presentation/logic/login_provider.dart';
import 'package:cms/presentation/logic/mpin_authset_provider.dart';
import 'package:cms/presentation/logic/onsite_provider.dart';
import 'package:cms/presentation/logic/product_gallery_provider.dart';
import 'package:cms/presentation/logic/product_provider.dart';
import 'package:cms/presentation/logic/reset_password_provider.dart';
import 'package:cms/presentation/logic/score_provider.dart';
import 'package:cms/presentation/logic/supportproduct_provider.dart';
import 'package:cms/presentation/logic/tokenrefresh_provider.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../data/repositories/file_upload_repository_impl.dart';
import '../data/repositories/getattendance_repository_impl.dart';
import '../data/repositories/product_repository_impl.dart';
import '../presentation/logic/get_attendance_provider.dart';

final GetIt sl = GetIt.instance;
void prepareSL() {
  sl.registerLazySingleton<http.Client>(() => http.Client());

  sl.registerLazySingleton<Urls>(() => Urls());

  sl.registerLazySingleton<Logindatasource>(() => Logindatasourceimpl(
        client: sl<http.Client>(),
      ));
  sl.registerLazySingleton<LoginRepository>(() => LoginRepositoryImpl(sl()));
  sl.registerLazySingleton<LoginProvider>(
      () => LoginProvider(repository: sl()));
  sl.registerLazySingleton<TokenRefreshDatasource>(
      () => TokenRefreshDatasourceImpl(client: sl<http.Client>()));
  sl.registerLazySingleton<TokenRefreshRepository>(
      () => TokenRefreshRepositoryImpl(sl()));
  sl.registerLazySingleton<TokenRefreshProvider>(
      () => TokenRefreshProvider(repository: sl()));

  sl.registerLazySingleton<CreateEnquiryDatasource>(
    () => CreateEnquiryDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );

  sl.registerLazySingleton<CreateEnquiryRepository>(
      () => CreateEnquiryRepositoryImpl(sl()));
  sl.registerLazySingleton<CreateEnquiryProvider>(
      () => CreateEnquiryProvider(repository: sl()));

  sl.registerLazySingleton<CreateSupportDatasource>(
    () => CreateSupportDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );

  sl.registerLazySingleton<CreateSupportRepository>(
      () => CreateSupportRepositoryImpl(sl()));
  sl.registerLazySingleton<CreateSupportProvider>(
      () => CreateSupportProvider(repository: sl()));

  sl.registerLazySingleton<FetchSupportDatasource>(
    () => FetchSupportDatasourceimpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<FetchSupportRepository>(
      () => FetchSupportRepositoryImpl(sl()));

  sl.registerLazySingleton<FetchSupportProvider>(
      () => FetchSupportProvider(repository: sl()));

  sl.registerLazySingleton<FetchPendingOnsiteDatasource>(
    () => FetchPendingOnsiteDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<FetchPendingOnsiteRepository>(
      () => FetchPendingOnsiteRepositoryImpl(sl()));

  sl.registerLazySingleton<FetchPendingOnsiteProvider>(
      () => FetchPendingOnsiteProvider(repository: sl()));

  sl.registerLazySingleton<FetchAllOnsiteDatasource>(
    () => FetchAllOnsiteDatasourceimpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<FetchAllOnsiteRepository>(
      () => FetchAllOnsiteRepositoryImpl(sl()));

  sl.registerLazySingleton<FetchaAllOnsiteProvider>(
      () => FetchaAllOnsiteProvider(repository: sl()));

  sl.registerLazySingleton<LeaveBalanceDatasource>(
    () => LeaveBalanceDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<LeaveBalanceRepository>(
      () => LeaveBalanceRepositoryImpl(sl()));

  sl.registerLazySingleton<LeaveBalanceProvider>(
      () => LeaveBalanceProvider(repository: sl()));

  sl.registerLazySingleton<ApplyLeaveDatasource>(
    () => ApplyLeaveDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<ApplyLeaveRepository>(
      () => ApplyLeaveRepositoryImpl(sl()));

  sl.registerLazySingleton<ApplyLeaveProvider>(
      () => ApplyLeaveProvider(repository: sl()));

  sl.registerLazySingleton<AppliedLeavesDatasource>(
    () => AppliedLeavesDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<AppliedLeaveRepository>(
      () => AppliedLeaveRepositoryImpl(sl()));

  sl.registerLazySingleton<AppliedLeaveProvider>(
      () => AppliedLeaveProvider(repository: sl()));

  sl.registerLazySingleton<HolidaysListDatasource>(
    () => HolidaysListDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<HolidaysListRepository>(
      () => HolidaysListRepositoryImpl(sl()));

  sl.registerLazySingleton<HolidaysListProvider>(
      () => HolidaysListProvider(repository: sl()));

  sl.registerLazySingleton<ProductDatasource>(
    () => ProductDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(sl()));

  sl.registerLazySingleton<ProductProvider>(
      () => ProductProvider(repository: sl()));

  sl.registerLazySingleton<ProductGalleryDatasource>(
    () => ProductGalleryDatasourcesImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<ProductGalleryRepository>(
      () => ProductGalleryRepositoryImpl(sl()));

  sl.registerLazySingleton<ProductGalleryProvider>(
      () => ProductGalleryProvider(repository: sl()));

  sl.registerLazySingleton<GetAttendanceDatasource>(
    () => GetAttendanceDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<GetAttendanceRepository>(
      () => GetAttendanceRepositoryImpl(sl()));

  sl.registerLazySingleton<GetAttendanceProvider>(
      () => GetAttendanceProvider(repository: sl()));

  sl.registerLazySingleton<SupportProductDatasource>(
    () => SupportProductDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<SupportProductRepository>(
      () => SupportProductRepositoryImpl(sl()));

  sl.registerLazySingleton<SupportProductProvider>(
      () => SupportProductProvider(repository: sl()));

  sl.registerLazySingleton<AttendanceApprovalDatasource>(
    () => AttendanceApprovalDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<AttendanceApprovalRepository>(
      () => AttendanceApprovalRepositoryImpl(sl()));

  sl.registerLazySingleton<AttendanceApprovalProvider>(
      () => AttendanceApprovalProvider(repository: sl()));

  sl.registerLazySingleton<AttendanceListDatsource>(
    () => AttendanceListDatsourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<AttendanceListRepository>(
      () => AttendanceListRepositoryImpl(sl()));

  sl.registerLazySingleton<AttendanceListProvider>(
      () => AttendanceListProvider(repository: sl()));

  sl.registerLazySingleton<OnsiteDatasource>(
    () => OnsiteDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<OnsiteRepository>(() => OnsiteRepositoryImpl(sl()));

  sl.registerLazySingleton<OnsiteProvider>(
      () => OnsiteProvider(repository: sl()));

  sl.registerLazySingleton<FileUploadDatsource>(
    () => FileUploadDatsourceimpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<FileUploadRepository>(
      () => FileUploadRepositoryImpl(sl()));

  sl.registerLazySingleton<FileUploadProvider>(
      () => FileUploadProvider(repository: sl()));

  sl.registerLazySingleton<FetchEnquiryDatasource>(
    () => FetchEnquiryDatasourceimpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<FetchEnquiryRepository>(
      () => FetchEnquiryRepositoryImpl(sl()));

  sl.registerLazySingleton<FetchEnquiryProvider>(
      () => FetchEnquiryProvider(repository: sl()));

  sl.registerLazySingleton<FetchLeadDatasource>(
    () => FetchLeadDatasourceimpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<FetchLeadRepository>(
      () => FetchLeadRepositoryImpl(sl()));

  sl.registerLazySingleton<FetchLeadProvider>(
      () => FetchLeadProvider(repository: sl()));

  sl.registerLazySingleton<ResetPasswordDatasource>(
    () => ResetPasswordDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<ResetPasswordRepository>(
      () => ResetPasswordRepositoryImpl(sl()));

  sl.registerLazySingleton<ResetPasswordProvider>(
      () => ResetPasswordProvider(repository: sl()));

  sl.registerLazySingleton<MyScoreDatasource>(
    () => MyScoreDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );

  sl.registerLazySingleton<MyScoreRepository>(
      () => MyScoreRepositoryImpl(sl()));

  sl.registerLazySingleton<ScoreProvider>(
      () => ScoreProvider(myScoreRepository: sl(), teamScoreRepository: sl()));

  sl.registerLazySingleton<TeamScoreDatasource>(
    () => TeamScoreDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<TeamScoreRepository>(
      () => TeamScoreRepositoryImpl(sl()));

  sl.registerLazySingleton<CreateLeadDatasource>(
    () => CreateLeadDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );

  sl.registerLazySingleton<CreateLeadRepository>(
      () => CreateLeadeRepositoryImpl(sl()));
  sl.registerLazySingleton<CreateLeadProvider>(
      () => CreateLeadProvider(repository: sl()));

  sl.registerLazySingleton<MpinAuthSetProvider>(() => MpinAuthSetProvider());

  sl.registerLazySingleton<FirebaseNotificationsDataSource>(
      () => FirebaseNotificationsDatasourceimpl(
            client: sl<http.Client>(),
          ));
  sl.registerLazySingleton<FirebaseNotificationRepository>(
      () => FirebaseNotificationRepositoryImpl(sl()));
  sl.registerLazySingleton<FirebaseNotificationProvider>(
      () => FirebaseNotificationProvider(firebaseNotificationRepository: sl()));
}
