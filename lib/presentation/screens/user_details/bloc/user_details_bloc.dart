import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:users_app/core/custom_types/app_exception.dart';
import 'package:users_app/data/models/user_model.dart';
import 'package:users_app/data/repositories/user_repository.dart';
import 'package:users_app/presentation/common/base_state.dart';
import 'package:users_app/presentation/common/status.dart';

part 'user_details_event.dart';
part 'user_details_state.dart';

class UserDetailsBloc extends Bloc<UserDetailsEvent, UserDetailsState> {
  final UserRepository _userRepository;

  UserDetailsBloc(this._userRepository) : super(UserDetailsState()) {
    on<LoadUserDetailsEvent>(_onLoadUserDetails);
  }

  Future<void> _onLoadUserDetails(
    LoadUserDetailsEvent event,
    Emitter<UserDetailsState> emit,
  ) async {
    emit(state.copyWith(status: Status.loading));

    final result = await _userRepository.getUserById(event.id);

    result.fold(
      (l) => emit(state.copyWith(status: Status.failure, failure: l)),
      (result) => emit(state.copyWith(status: Status.success, user: result)),
    );
  }
}
