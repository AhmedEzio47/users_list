part of 'user_details_bloc.dart';

final class UserDetailsState extends BaseState {
  final UserModel? user;

  const UserDetailsState({
    super.status = Status.initial,
    super.failure,
    this.user,
  });

  UserDetailsState copyWith({
    Status? status,
    AppException? failure,
    UserModel? user,
  }) {
    return UserDetailsState(
      status: status ?? this.status,
      failure: failure ?? this.failure,
      user: user ?? this.user,
    );
  }
}
