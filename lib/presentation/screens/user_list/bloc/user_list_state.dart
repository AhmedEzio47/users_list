part of 'user_list_bloc.dart';

final class UserListState extends BaseState {
  final List<UserModel> users;
  final bool isLoadingMore;
  final int currentPage;
  final int totalPages;

  bool get hasReachedMax {
    final result = currentPage >= totalPages;
    return result;
  }

  const UserListState({
    super.status = Status.initial,
    super.failure,
    this.users = const [],
    this.isLoadingMore = false,
    this.currentPage = 1,
    this.totalPages = 2,
  });

  UserListState copyWith({
    Status? status,
    AppException? failure,
    List<UserModel>? users,
    bool? isLoadingMore,
    int? currentPage,
    int? totalPages,
  }) {
    return UserListState(
      status: status ?? this.status,
      failure: failure ?? this.failure,
      users: users ?? this.users,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
    );
  }

  @override
  List<Object?> get props =>
      super.props..addAll([users, currentPage, isLoadingMore, totalPages]);
}
