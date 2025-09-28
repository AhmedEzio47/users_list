import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:users_app/data/models/user_model.dart';
import 'package:users_app/presentation/common/avatar_color.dart';
import 'package:users_app/presentation/screens/user_details/widgets/contact_section.dart';
import 'package:users_app/presentation/widgets/base_bloc_consumer.dart';
import 'package:users_app/presentation/widgets/error_state.dart';
import 'package:users_app/presentation/widgets/loading_state.dart';
import 'package:users_app/presentation/widgets/user_avatar.dart';

import 'bloc/user_details_bloc.dart';

class UserDetailsScreen extends StatelessWidget with AvatarColor {
  const UserDetailsScreen({super.key, required this.userId});

  final int userId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BaseBlocConsumer<UserDetailsBloc, UserDetailsState>(
          onLoading: (context, state) => LoadingState(),
          onFailure: (context, state) => ErrorState(
            message:
                state.failure?.getLocalizedMessage(context) ?? 'Error occurred',
            onRetry: () =>
                context.read<UserDetailsBloc>()
                  ..add(LoadUserDetailsEvent(userId)),
          ),
          onSuccess: (context, state) {
            return CustomScrollView(
              slivers: [
                _buildSliverAppBar(context, state.user!),
                SliverToBoxAdapter(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          ContactSection(user: state.user!),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context, UserModel user) {
    return SliverAppBar(
      expandedHeight: 300,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: getAvatarColor(user.id),
      iconTheme: const IconThemeData(color: Colors.white),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                getAvatarColor(user.id),
                getAvatarColor(user.id).withValues(alpha: 0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UserAvatar(user: user, size: 120),
                const SizedBox(height: 20),
                Text(
                  user.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '@${user.username}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
