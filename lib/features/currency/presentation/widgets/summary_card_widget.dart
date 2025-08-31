import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SummaryCardWidget extends StatelessWidget {
  final String title;
  final double value;
  final Color bgColor;
  final Color textColor;
  final DateTime? date;

  const SummaryCardWidget({
    super.key,
    required this.title,
    required this.value,
    required this.bgColor,
    required this.textColor,
    this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 100,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 14, color: textColor)),
            const SizedBox(height: 6),
            Text(
              value.toStringAsFixed(4),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            if (date != null)
              Text(
                DateFormat("MMM d").format(date!),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: textColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
