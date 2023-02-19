import 'package:get_it/get_it.dart';
import 'package:network_info/network_info.dart';
import 'package:local_datasource/local_datasource.dart';
import 'package:remote_datasource/remote_datasource.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:offline_first_workflow/src/features/checking_internet/domain/repositories/check_internet_repository.dart';
import 'package:offline_first_workflow/src/features/checking_internet/domain/usecases/check_internet.dart';
import 'package:offline_first_workflow/src/features/checking_internet/domain/usecases/on_connectivity_change.dart';
import 'package:offline_first_workflow/src/features/checking_internet/presentation/bloc/check_internet/check_internet_bloc.dart';
import 'package:offline_first_workflow/src/features/badge/data/datasources/badge_local_datasource.dart';
import 'package:offline_first_workflow/src/features/badge/data/datasources/badge_remote_datasource.dart';
import 'package:offline_first_workflow/src/features/badge/domain/repositories/badge_repository.dart';
import 'package:offline_first_workflow/src/features/badge/domain/usecases/get_divisa.dart';

import '../../features/badge/data/dtos/badge_dto_local.dart';

final serviceLocator = GetIt.instance;

List<HiveConfig> boxes = [
  HiveConfig(
    adaptar: BadgeDtoLocalAdapter(),
    nameOpenBox: "badge",
    box: true,
  ),
  // HiveConfig(
  //   adaptar: BadgeDtoLocalAdapter(),
  //   nameOpenBox: "history",
  //   box: true,
  // ),
];

Future<void> init() async {
  // // Bloc
  serviceLocator.registerFactory(() => CheckInternetBloc(
        serviceLocator<CheckInternet>(),
        serviceLocator<OnConnectivityChanged>(),
      ));

  //UseCases
  serviceLocator.registerSingletonAsync<GetDivisa>(
    () async {
      final badgeRepository = await serviceLocator.getAsync<IBadgeRepository>();
      return GetDivisa(repository: badgeRepository);
    },
  );

  serviceLocator.registerLazySingleton(() =>
      CheckInternet(repository: serviceLocator<ICheckInternetRepository>()));

  serviceLocator.registerLazySingleton(() => OnConnectivityChanged(
      repository: serviceLocator<ICheckInternetRepository>()));

  //Respositories
  serviceLocator.registerLazySingletonAsync<IBadgeRepository>(
    () async {
      return BadgeRepositoryImpl(
        remoteSource: serviceLocator<IBadgeRemoteDataSource>(),
        localSource: await serviceLocator.getAsync<IBadgeLocalDataSource>(),
        networkInfo: serviceLocator<INetworkInfoRepository>(),
      );
    },
  );

  serviceLocator.registerLazySingleton<ICheckInternetRepository>(
    () => CheckInternetRepositoryImpl(
        networkInfo: serviceLocator<INetworkInfoRepository>()),
  );

  //Remote DataSources
  serviceLocator.registerLazySingleton<IBadgeRemoteDataSource>(() =>
      BadgeRemoteDataSourceImpl(
          repository: serviceLocator<RemoteRepository>()));

  // Local DataSources
  serviceLocator.registerLazySingletonAsync<IBadgeLocalDataSource>(() async =>
      BadgeLocalDataSourceImpl(
          repository: await serviceLocator.getAsync<LocalRepository>()));

  //Packages
  serviceLocator.registerSingleton<INetworkInfoRepository>(NetworkInfo());

  serviceLocator.registerSingleton<RemoteRepository>(
      RemoteRepository(baseUrl: dotenv.env['URLBASE'] ?? ""));

  serviceLocator.registerSingletonAsync<LocalRepository>(
      () async => LocalRepository.createConstructor(values: boxes));
}
