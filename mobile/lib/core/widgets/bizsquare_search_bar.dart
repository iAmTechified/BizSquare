import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';

/// Clean, standardized search bar that prevents double-border input wrapping issues.
class BizSquareSearchBar extends StatelessWidget {
  final String value;
  final String hintText;
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;
  final VoidCallback? onFilterTap;

  const BizSquareSearchBar({
    super.key,
    required this.value,
    this.hintText = 'Search...',
    required this.onChanged,
    this.onClear,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: 44,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF161E2E) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? const Color(0xFF2A364F) : const Color(0xFFE2E8F0),
          width: 1.0,
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          HugeIcon(
            icon: HugeIcons.strokeRoundedSearch01,
            color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: TextEditingController(text: value)..selection = TextSelection.collapsed(offset: value.length),
              onChanged: onChanged,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A),
              ),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: GoogleFonts.plusJakartaSans(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (value.isNotEmpty)
            GestureDetector(
              onTap: () {
                onChanged('');
                if (onClear != null) onClear!();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedCancel01,
                  color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                  size: 16,
                ),
              ),
            ),
          if (onFilterTap != null)
            GestureDetector(
              onTap: onFilterTap,
              child: Padding(
                padding: const EdgeInsets.only(right: 12, left: 4),
                child: HugeIcon(
                  icon: HugeIcons.strokeRoundedFilter,
                  color: const Color(0xFF0058FF),
                  size: 18,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
