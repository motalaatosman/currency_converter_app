import 'package:flutter/material.dart';

class CurrencyPairCardWidget extends StatelessWidget {
  final String fromCurrency;
  final String toCurrency;
  final double currentRate;

  const CurrencyPairCardWidget({
    super.key,
    required this.currentRate,
    required this.fromCurrency,
    required this.toCurrency,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              _currencyBox(fromCurrency),
              const SizedBox(width: 8),
              const Icon(Icons.swap_horiz, color: Colors.grey),
              const SizedBox(width: 8),
              _currencyBox(toCurrency),
            ],
          ),
          Text(
            currentRate.toStringAsFixed(4),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // 🔹 Currency Box
  Widget _currencyBox(String code) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        code,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
    );
  }
}
