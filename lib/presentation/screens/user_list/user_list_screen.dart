import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:users_app/core/injection.dart';
import 'package:users_app/presentation/common/status.dart';
import 'package:users_app/presentation/screens/user_details/user_details_screen.dart';
import 'package:users_app/presentation/widgets/base_bloc_consumer.dart';
import 'package:users_app/presentation/widgets/error_state.dart';
import 'package:users_app/presentation/widgets/user_card.dart';

import '../user_details/bloc/user_details_bloc.dart';
import 'bloc/user_list_bloc.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  late ScrollController _scrollController;
  bool _hasScrollListener = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  bool _isBottom(UserListState state) {
    if (!_scrollController.hasClients ||
        state.hasReachedMax ||
        state.isLoadingMore) {
      return false;
    }
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<UserListBloc>()..add(LoadUsersEvent()),
      child: Scaffold(
        body: Builder(
          builder: (context) {
            if (!_hasScrollListener) {
              _scrollController.addListener(() {
                final currentState = context.read<UserListBloc>().state;
                if (currentState.status == Status.success &&
                    _isBottom(currentState)) {
                  context.read<UserListBloc>().add(LoadMoreUsersEvent());
                }
              });
              _hasScrollListener = true;
            }

            return BaseBlocConsumer<UserListBloc, UserListState>(
              onLoading: (context, state) => _LoadingState(),
              onFailure: (context, state) => ErrorState(
                message:
                    state.failure?.getLocalizedMessage(context) ??
                    'Error occurred',
                onRetry: () =>
                    context.read<UserListBloc>().add(LoadUsersEvent()),
              ),
              onSuccess: (context, state) {
                return CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    _buildSliverAppBar(),
                    _buildHeaderCurve(),
                    SliverToBoxAdapter(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          context.read<UserListBloc>().add(RefreshUsersEvent());
                        },
                        child: Column(
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: state.users.length,
                              itemBuilder: (context, index) {
                                final user = state.users[index];
                                return UserCard(
                                  user: user,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => BlocProvider(
                                          create: (context) =>
                                              getIt<UserDetailsBloc>()..add(
                                                LoadUserDetailsEvent(user.id),
                                              ),
                                          child: UserDetailsScreen(
                                            userId: user.id,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),

                            // Loading more indicator
                            if (state.isLoadingMore) _LoadingMore(),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Users',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Discover amazing people',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCurve() {
    return SliverToBoxAdapter(
      child: Container(
        height: 20,
        decoration: const BoxDecoration(
          color: Color(0xFFF8FAFC),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF6366F1).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF6366F1)),
                ),
              ),
              SizedBox(width: 12),
              Text(
                'Loading more users...',
                style: TextStyle(
                  color: Color(0xFF6366F1),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingMore extends StatelessWidget {
  const _LoadingMore();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF6366F1).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF6366F1)),
                ),
              ),
              SizedBox(width: 12),
              Text(
                'Loading more users...',
                style: TextStyle(
                  color: Color(0xFF6366F1),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
