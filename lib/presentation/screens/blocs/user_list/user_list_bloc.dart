import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:users_app/core/custom_types/app_exception.dart';
import 'package:users_app/data/models/user_model.dart';
import 'package:users_app/data/repositories/user_repository.dart';
import 'package:users_app/presentation/common/base_state.dart';
import 'package:users_app/presentation/common/status.dart';

part 'user_list_event.dart';
part 'user_list_state.dart';

class UserListBloc extends Bloc<UserListEvent, UserListState> {
  final UserRepository _userRepository;
  final int _pageSize = 6;

  UserListBloc(this._userRepository) : super(UserListState()) {
    on<LoadUsersEvent>(_onLoadUsers);
    on<LoadMoreUsersEvent>(_onLoadMoreUsers);
    on<RefreshUsersEvent>(_onRefreshUsers);
  }

  Future<void> _onLoadUsers(
    LoadUsersEvent event,
    Emitter<UserListState> emit,
  ) async {
    emit(state.copyWith(status: Status.loading));

    final result = await _userRepository.getUsers(
      page: state.currentPage,
      limit: _pageSize,
    );

    result.fold(
      (l) => emit(state.copyWith(status: Status.failure, failure: l)),
      (result) => emit(
        state.copyWith(
          users: result.users,
          status: Status.success,
          totalPages: result.totalPages,
          isLoadingMore: false,
        ),
      ),
    );
  }

  Future<void> _onLoadMoreUsers(
    LoadMoreUsersEvent event,
    Emitter<UserListState> emit,
  ) async {
    if (state.status == Status.success && !state.hasReachedMax) {
      emit(state.copyWith(isLoadingMore: true));

      final result = await _userRepository.getUsers(
        page: state.currentPage + 1,
        limit: _pageSize,
      );

      result.fold(
        (l) {
          emit(state.copyWith(isLoadingMore: false));
          emit(state.copyWith(status: Status.failure, failure: l));
        },
        (result) {
          final allUsers = [...state.users, ...result.users];

          emit(
            state.copyWith(
              status: Status.success,
              users: allUsers,
              isLoadingMore: false,
              currentPage: state.currentPage + 1,
              totalPages: result.totalPages,
            ),
          );
        },
      );
    }
  }

  Future<void> _onRefreshUsers(
    RefreshUsersEvent event,
    Emitter<UserListState> emit,
  ) async {
    emit(state.copyWith(currentPage: 1));
    add(LoadUsersEvent());
  }
}
