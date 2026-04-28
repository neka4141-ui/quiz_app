import 'package:flutter/material.dart';

class PlayerAvatar extends StatelessWidget {
  final String name;
  final String? initials;
  final bool isOnline;
  final double size;
  final bool showStatus;
  final Color? backgroundColor;

  const PlayerAvatar({
    super.key,
    required this.name,
    this.initials,
    this.isOnline = true,
    this.size = 48,
    this.showStatus = true,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: backgroundColor ?? _getAvatarColor(name),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(
              initials ?? _getInitials(name),
              style: TextStyle(
                color: Colors.white,
                fontSize: size * 0.35,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        if (showStatus)
          Positioned(
            bottom: 0,
            right: 0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: size * 0.35,
              height: size * 0.35,
              decoration: BoxDecoration(
                color: isOnline ? const Color(0xFF00E676) : Colors.grey,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (isOnline ? const Color(0xFF00E676) : Colors.grey)
                        .withOpacity(0.5),
                    blurRadius: 8,
                    spreadRadius: 2,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Color _getAvatarColor(String name) {
    final colors = [
      const Color(0xFF6C63FF),
      const Color(0xFF00D2FF),
      const Color(0xFFFF6B6B),
      const Color(0xFFFFD93D),
      const Color(0xFF6BCB77),
      const Color(0xFF4D96FF),
      const Color(0xFFFF8C42),
      const Color(0xFF9B59B6),
    ];
    final hash = name.hashCode.abs();
    return colors[hash % colors.length];
  }

  String _getInitials(String name) {
    final names = name.split(' ');
    if (names.length >= 2) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    }
    return name.length >= 2
        ? name.substring(0, 2).toUpperCase()
        : name.toUpperCase();
  }
}
