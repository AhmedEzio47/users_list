import 'package:flutter/material.dart';
import 'package:users_app/data/models/user_model.dart';
import 'package:users_app/presentation/common/avatar_color.dart';

class UserAvatar extends StatelessWidget with AvatarColor {
  const UserAvatar({super.key, required this.user, this.size = 60});

  final UserModel user;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'avatar-${user.id}',
      child: Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              getAvatarColor(user.id),
              getAvatarColor(user.id).withValues(alpha: 0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: getAvatarColor(user.id).withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: user.avatar?.isNotEmpty == true
            ? Image.network(user.avatar!)
            : Center(
                child: Text(
                  user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
      ),
    );
  }
}
