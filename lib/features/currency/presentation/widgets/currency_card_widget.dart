import 'package:currency_converter_app/core/theme/colors_manager.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/shared_widgets/custom_cached_image.dart';
import '../../domain/entities/currency_entity.dart';

class CurrencyCardWidget extends StatelessWidget {
  final String title;
  final String selectedCurrency;
  final List<CurrencyEntity> currencies;
  final ValueChanged<String?> onChanged;
  final TextEditingController? controller;
  final bool isEditable;

  const CurrencyCardWidget({
    super.key,
    required this.title,
    required this.selectedCurrency,
    required this.currencies,
    required this.onChanged,
    this.controller,
    this.isEditable = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: selectedCurrency,
                  decoration: const InputDecoration(border: InputBorder.none),
                  items: currencies.map((c) {
                    return DropdownMenuItem<String>(
                      value: c.code,
                      child: Row(
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: CustomCachedImage(
                              imgUrl: c.flagUrl,
                              boxFit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            width: 250,
                            child: Text(
                              "${c.code} - ${c.name.trim()}",
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: onChanged,
                ),
              ),
            ],
          ),
          if (isEditable) ...[
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              style: Theme.of(context).textTheme.bodyMedium,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "Enter amount",
              ),
            ),
          ],
        ],
      ),
    );
  }
}
