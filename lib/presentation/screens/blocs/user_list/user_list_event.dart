part of 'user_list_bloc.dart';

abstract class UserListEvent {}

class LoadUsersEvent extends UserListEvent {}

class LoadMoreUsersEvent extends UserListEvent {}

class RefreshUsersEvent extends UserListEvent {}

