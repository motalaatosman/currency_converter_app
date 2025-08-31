import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/colors_manager.dart';

class DayRateTileWidget extends StatelessWidget {
  final DateTime date;
  final double value;
  final bool today;
  final double change;

  const DayRateTileWidget({
    super.key,
    required this.date,
    required this.value,
    required this.today,
    required this.change,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: today ? Colors.blue[50] : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                today ? "Today" : DateFormat("MMM d").format(date),
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                today
                    ? DateFormat("MMM d, yyyy").format(date)
                    : DateFormat("EEEE").format(date),
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: ColorsManager.gray),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value.toStringAsFixed(4),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                "${change >= 0 ? "+" : ""}${change.toStringAsFixed(2)}%",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: change >= 0 ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
