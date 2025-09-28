import 'package:users_app/data/models/user_model.dart';

class UsersModel {
  final List<UserModel> users;
  final int totalPages;

  const UsersModel({required this.users, required this.totalPages});

  factory UsersModel.fromJson(Map<String, dynamic> json) => UsersModel(
    users: (json['data'] as List)
        .map((user) => UserModel.fromJson(user))
        .toList(),
    totalPages: json['total_pages'],
  );
}
