import 'package:flutter/material.dart';

class CurrencyDropdown extends StatelessWidget {
  final List<String> items;
  final String selected;
  final ValueChanged<String?> onChanged;

  const CurrencyDropdown({
    super.key,
    required this.items,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selected,
      isExpanded: true,
      items: items
          .map((e) => DropdownMenuItem(
        value: e,
        child: Text(e),
      ))
          .toList(),
      onChanged: onChanged,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
    );
  }
}
