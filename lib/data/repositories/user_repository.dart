import 'package:dartz/dartz.dart';
import 'package:flutter_common_package/network_layer.dart';
import 'package:users_app/core/custom_types/app_exception.dart';
import 'package:users_app/core/custom_types/result.dart';
import 'package:users_app/data/models/user_model.dart';
import 'package:users_app/data/models/users_model.dart';
import 'package:users_app/network/api_endpoints.dart';

abstract interface class UserRepository {
  Result<UsersModel> getUsers({int page = 1, int limit = 6});
  Result<UserModel> getUserById(int id);
}

class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl(this.networkManager);

  final NetworkManager networkManager;

  @override
  Result<UsersModel> getUsers({int page = 1, int limit = 6}) async {
    try {
      const appId = String.fromEnvironment('api_key');
      final result = await networkManager.request(
        RouteConfig(
          path: APIEndpoints.users.endpoint.path,
          requestType: RequestType.get,
          parameters: {'api_key': appId, 'page': page},
          shouldCacheResponse: true,
          maxCacheAge: APIEndpoints.users.endpoint.cacheValidityDuration,
        ),
      );
      return Right(UsersModel.fromJson(result));
    } catch (ex) {
      return Left(AppException.fromException(ex));
    }
  }

  @override
  Result<UserModel> getUserById(int id) async {
    try {
      const appId = String.fromEnvironment('api_key');
      final result = await networkManager.request(
        RouteConfig(
          path: APIEndpoints.singleUser.endpoint.path.replaceAll(
            '{id}',
            id.toString(),
          ),
          requestType: RequestType.get,
          parameters: {'api_key': appId},
        ),
      );
      return Right(UserModel.fromJson(result['data']));
    } catch (ex) {
      return Left(AppException.fromException(ex));
    }
  }
}
