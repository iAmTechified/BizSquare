import 'package:flutter/material.dart';
import '../services/avatar_service.dart';
import 'dicebear_avatar.dart';

class AnimatedCritterAvatar extends StatelessWidget {
  final CritterAvatar avatar;
  final double size;
  final bool isInteractive;
  final bool showGlow;
  final bool showOfflineBadge;
  final VoidCallback? onTap;

  const AnimatedCritterAvatar({
    super.key,
    required this.avatar,
    this.size = 80,
    this.isInteractive = true,
    this.showGlow = true,
    this.showOfflineBadge = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return DiceBearAvatar(
      seed: avatar.name.isEmpty ? avatar.id : avatar.name,
      size: size,
      onTap: isInteractive ? onTap : null,
    );
  }
}
