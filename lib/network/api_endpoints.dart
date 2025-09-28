import 'api_endpoint.dart';

enum APIEndpoints {
  users(
    APIEndpoint(path: '/api/users', cacheValidityDuration: Duration(days: 1)),
  ),
  singleUser(APIEndpoint(path: '/api/users/{id}'));

  const APIEndpoints(this.endpoint);

  final APIEndpoint endpoint;
}
