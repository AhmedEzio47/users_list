part of 'user_details_bloc.dart';

sealed class UserDetailsEvent {
  const UserDetailsEvent();
}

class LoadUserDetailsEvent extends UserDetailsEvent {
  const LoadUserDetailsEvent(this.id);

  final int id;
}
