import 'package:flutter/material.dart';
import '../../../../core/widgets/bizsquare_search_bar.dart';

class ContactsSearchBar extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;
  final VoidCallback? onFilterTap;

  const ContactsSearchBar({
    super.key,
    required this.value,
    required this.onChanged,
    this.onClear,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return BizSquareSearchBar(
      value: value,
      hintText: 'Search contacts by name, offer, or phone...',
      onChanged: onChanged,
      onClear: onClear,
      onFilterTap: onFilterTap,
    );
  }
}
