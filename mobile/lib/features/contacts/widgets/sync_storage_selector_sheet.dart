import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

class SyncAccountOption {
  final String id;
  final String label;
  final String emailOrType;
  final dynamic icon;
  final bool isDefault;

  const SyncAccountOption({
    required this.id,
    required this.label,
    required this.emailOrType,
    required this.icon,
    this.isDefault = false,
  });
}

class SyncStorageSelectorSheet extends StatefulWidget {
  final String currentSelectedAccountId;
  final ValueChanged<SyncAccountOption> onAccountSelected;

  const SyncStorageSelectorSheet({
    super.key,
    required this.currentSelectedAccountId,
    required this.onAccountSelected,
  });

  static Future<void> show(
    BuildContext context, {
    required String currentSelectedAccountId,
    required ValueChanged<SyncAccountOption> onAccountSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => SyncStorageSelectorSheet(
        currentSelectedAccountId: currentSelectedAccountId,
        onAccountSelected: onAccountSelected,
      ),
    );
  }

  @override
  State<SyncStorageSelectorSheet> createState() => _SyncStorageSelectorSheetState();
}

class _SyncStorageSelectorSheetState extends State<SyncStorageSelectorSheet> {
  late String _selectedId;

  static final List<SyncAccountOption> _availableAccounts = [
    const SyncAccountOption(
      id: 'google_primary',
      label: 'Google Account (Primary)',
      emailOrType: 'bizsquare.user@gmail.com',
      icon: HugeIcons.strokeRoundedGoogle,
      isDefault: true,
    ),
    const SyncAccountOption(
      id: 'phone_storage',
      label: 'Device Storage',
      emailOrType: 'Phone Internal Memory',
      icon: HugeIcons.strokeRoundedSmartPhone01,
    ),
    const SyncAccountOption(
      id: 'sim_card_1',
      label: 'SIM Card (SIM 1)',
      emailOrType: 'MTN / Local SIM',
      icon: HugeIcons.strokeRoundedSdCard,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedId = widget.currentSelectedAccountId.isEmpty
        ? 'google_primary'
        : widget.currentSelectedAccountId;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF161E2E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 18),

          Text(
            'Target Contact Storage',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A),
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Choose where your Square Contacts are synced to on your phone.',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 18),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _availableAccounts.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final acc = _availableAccounts[index];
              final isSelected = _selectedId == acc.id;

              return InkWell(
                onTap: () {
                  setState(() => _selectedId = acc.id);
                  widget.onAccountSelected(acc);
                  Navigator.pop(context);
                },
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF0058FF).withValues(alpha: 0.08)
                        : (isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC)),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF0058FF)
                          : (isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0)),
                      width: isSelected ? 1.8 : 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF0058FF).withValues(alpha: 0.15)
                              : (isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0)),
                          shape: BoxShape.circle,
                        ),
                        child: HugeIcon(
                          icon: acc.icon,
                          color: isSelected ? const Color(0xFF0058FF) : (isDark ? Colors.white : const Color(0xFF0F172A)),
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              acc.label,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A),
                              ),
                            ),
                            Text(
                              acc.emailOrType,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12,
                                color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: Color(0xFF0058FF),
                          size: 20,
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
