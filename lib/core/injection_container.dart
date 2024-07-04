import 'package:cms/core/constants/contants.dart';
import 'package:cms/data/data_sources/create_lead_datasource.dart';
import 'package:cms/data/data_sources/create_support_datasource.dart';
import 'package:cms/data/data_sources/fetch_lead_datasource.dart';
import 'package:cms/data/data_sources/fetch_onsite_datasource.dart';
import 'package:cms/data/data_sources/fetch_support_datasource.dart';
import 'package:cms/data/data_sources/login_datasource.dart';
import 'package:cms/data/data_sources/token_refresh_datasource.dart';
import 'package:cms/data/repositories/create_lead_repository_impl.dart';
import 'package:cms/data/repositories/create_support_repository_impl.dart';
import 'package:cms/data/repositories/fetch_lead_repository_impl.dart';
import 'package:cms/data/repositories/fetch_onsite_repository_impl.dart';
import 'package:cms/data/repositories/fetch_support_repository_impl.dart';
import 'package:cms/data/repositories/login_repository_impl.dart';
import 'package:cms/data/repositories/tokenrefresh_repository_impl.dart';
import 'package:cms/domain/repositories/create_lead_repository.dart';
import 'package:cms/domain/repositories/create_support_repository.dart';
import 'package:cms/domain/repositories/fetch_lead_repositories.dart';
import 'package:cms/domain/repositories/fetch_onsite_repositories.dart';
import 'package:cms/domain/repositories/fetch_support_repository.dart';
import 'package:cms/domain/repositories/login_repository.dart';
import 'package:cms/domain/repositories/token_refresh_repository.dart';
import 'package:cms/presentation/logic/create_lead_provider.dart';
import 'package:cms/presentation/logic/create_support_provider.dart';
import 'package:cms/presentation/logic/fetch_lead_provider.dart';
import 'package:cms/presentation/logic/fetch_onsite_provider.dart';
import 'package:cms/presentation/logic/fetch_support_provider.dart';
import 'package:cms/presentation/logic/login_provider.dart';
import 'package:cms/presentation/logic/tokenrefresh_provider.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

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

  sl.registerLazySingleton<CreateLeadDatasource>(
    () => CreateLeadDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );

  sl.registerLazySingleton<CreateLeadRepository>(
      () => CreateLeadRepositoryImpl(sl()));
  sl.registerLazySingleton<CreateLeadProvider>(
      () => CreateLeadProvider(repository: sl()));
  sl.registerLazySingleton<FetchLeadDatasource>(() => FetchLeadDatasourceimpl(
        client: sl<http.Client>(),
      ));
  sl.registerLazySingleton<FetchLeadRepository>(
      () => FetchLeadRepositoryImpl(sl()));
  sl.registerLazySingleton<FetchLeadProvider>(
      () => FetchLeadProvider(repository: sl()));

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

  sl.registerLazySingleton<FetchOnsiteDatasource>(
    () => FetchOnsiteDatasourceImpl(
      client: sl<http.Client>(),
    ),
  );
  sl.registerLazySingleton<FetchOnsiteRepository>(
      () => FetchOnsiteRepositoryImpl(sl()));

  sl.registerLazySingleton<FetchOnsiteProvider>(
      () => FetchOnsiteProvider(repository: sl()));
}
