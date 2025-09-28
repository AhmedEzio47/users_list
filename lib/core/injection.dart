import 'package:flutter_common_package/networking/client/network_manager.dart';
import 'package:flutter_common_package/networking/client/networking_models/config_models/global_network_config.dart';
import 'package:get_it/get_it.dart';
import 'package:users_app/data/repositories/user_repository.dart';
import 'package:users_app/presentation/screens/blocs/user_details/user_details_bloc.dart';
import 'package:users_app/presentation/screens/blocs/user_list/user_list_bloc.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  getIt.registerSingleton<NetworkManager>(NetworkManager.instance);
  await getIt<NetworkManager>().configure(
    GlobalNetworkConfig(baseUrl: 'https://reqres.in'),
  );

  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(getIt()),
  );

  getIt.registerFactory<UserListBloc>(
    () => UserListBloc(getIt<UserRepository>()),
  );

  getIt.registerFactory<UserDetailsBloc>(
    () => UserDetailsBloc(getIt<UserRepository>()),
  );
}
