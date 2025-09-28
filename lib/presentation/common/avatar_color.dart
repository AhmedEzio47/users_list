import 'dart:ui';

mixin AvatarColor {
  Color getAvatarColor(int id) {
    final colors = [
      const Color(0xFF6366F1),
      const Color(0xFF8B5CF6),
      const Color(0xFFEC4899),
      const Color(0xFFEF4444),
      const Color(0xFFF59E0B),
      const Color(0xFF10B981),
      const Color(0xFF06B6D4),
      const Color(0xFF8B5CF6),
    ];
    return colors[id % colors.length];
  }
}
