import 'package:flutter/material.dart';
import 'package:users_app/data/models/user_model.dart';
import 'package:users_app/presentation/screens/user_details/widgets/section.dart';

import 'info_tile.dart';

class ContactSection extends StatelessWidget {
  final UserModel user;

  const ContactSection({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Section(
      title: 'Contact Information',
      icon: Icons.contact_phone,
      iconColor: const Color(0xFF6366F1),
      children: [
        InfoTile(
          icon: Icons.email_outlined,
          label: 'Email',
          value: user.email,
          iconColor: const Color(0xFF6366F1),
        ),
        const SizedBox(height: 16),
        InfoTile(
          icon: Icons.phone_outlined,
          label: 'Phone',
          value: user.phone,
          iconColor: const Color(0xFF8B5CF6),
        ),
        const SizedBox(height: 16),
        InfoTile(
          icon: Icons.language_outlined,
          label: 'Website',
          value: user.website,
          iconColor: const Color(0xFF10B981),
        ),
      ],
    );
  }
}
