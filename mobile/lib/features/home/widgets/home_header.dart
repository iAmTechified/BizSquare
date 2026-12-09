import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/widgets/dicebear_avatar.dart';
import '../../../../core/widgets/avatar_picker_sheet.dart';
import '../../../../core/providers/auth_state_provider.dart';

class HomeHeader extends ConsumerWidget {
  final int unreadCount;
  final bool isNewUser;

  const HomeHeader({
    super.key,
    this.unreadCount = 0,
    this.isNewUser = false,
  });

  String _getGreeting() {
    if (isNewUser) return 'Welcome,';
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning,';
    if (hour < 17) return 'Good afternoon,';
    return 'Good evening,';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch auth state directly — any profile update (name, avatar) reflects
    // immediately everywhere without needing a manual refresh.
    final authState = ref.watch(userStateProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final displayName = authState.businessName ?? authState.username ?? 'Partner';
    // Use business name first, then username as the DiceBear seed
    final avatarSeed = authState.username ?? authState.businessName ?? 'partner';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left: Avatar & Spacious Greeting
          Expanded(
            child: Row(
              children: [
                DiceBearAvatar(
                  seed: avatarSeed,
                  size: 48,
                  onTap: () => AvatarPickerSheet.show(context),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _getGreeting(),
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        displayName,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          color: isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A),
                          letterSpacing: -0.3,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Right: Notification Bell with Unread Badge
          InkWell(
            onTap: () => context.push('/notifications'),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF161E2E) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark ? const Color(0xFF2A364F) : const Color(0xFFE2E8F0),
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  HugeIcon(
                    icon: HugeIcons.strokeRoundedNotification01,
                    color: isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A),
                    size: 22,
                  ),
                  if (unreadCount > 0)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 9,
                        height: 9,
                        decoration: const BoxDecoration(
                          color: Color(0xFF0058FF),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
