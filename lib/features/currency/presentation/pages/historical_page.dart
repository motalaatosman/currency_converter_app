import 'package:currency_converter_app/core/utils/base_widgets/base_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/helpers/tools.dart';
import '../../../../core/utils/shared_widgets/custom_app_bar.dart';
import '../bloc/currency_bloc.dart';
import '../bloc/currency_event.dart';
import '../bloc/currency_state.dart';
import '../widgets/currency_pair_card_widget.dart';
import '../widgets/day_rate_tile_widget.dart';
import '../widgets/summary_card_widget.dart';

class HistoricalPage extends StatelessWidget {
  final String fromCurrency;
  final String toCurrency;

  const HistoricalPage({
    super.key,
    required this.fromCurrency,
    required this.toCurrency,
  });

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      initFunction: () {
        context.read<CurrencyBloc>().add(
          LoadHistoricalDataEvent(fromCurrency, toCurrency),
        );
      },
      appBar: const CustomAppBar(title: "Exchange History"),
      body: BlocConsumer<CurrencyBloc, CurrencyState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            Tools.showToast(context, state.errorMessage ?? '');
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.historical != null) {
            final rates = state.historical!.rates.entries.toList()
              ..sort((a, b) => b.key.compareTo(a.key)); // sort desc by date
            // Extract values for summary
            final values = rates.map((e) => e.value).toList();
            final highest = values.reduce((a, b) => a > b ? a : b);
            final lowest = values.reduce((a, b) => a < b ? a : b);
            final average = values.reduce((a, b) => a + b) / values.length;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CurrencyPairCardWidget(
                    fromCurrency: fromCurrency,
                    toCurrency: toCurrency,
                    currentRate: rates.first.value,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "Last 7 Days",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  ...rates.asMap().entries.map((entry) {
                    final index = entry.key;
                    final date = entry.value.key;
                    final value = entry.value.value;

                    final today = index == 0;
                    final prevValue = index < rates.length - 1
                        ? rates[index + 1].value
                        : value;
                    final change = ((value - prevValue) / prevValue) * 100;

                    return DayRateTileWidget(
                      date: date,
                      value: value,
                      today: today,
                      change: change,
                    );
                  }),
                  const SizedBox(height: 24),
                  Text(
                    "7-Day Summary",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      SummaryCardWidget(
                        title: 'Highest',
                        value: highest,
                        bgColor: Colors.green[50]!,
                        textColor: Colors.green,
                        date: rates.firstWhere((e) => e.value == highest).key,
                      ),
                      const SizedBox(width: 8),
                      SummaryCardWidget(
                        title: 'Average',
                        value: average,
                        bgColor: Colors.blue[50]!,
                        textColor: Colors.blue,
                      ),
                      const SizedBox(width: 8),
                      SummaryCardWidget(
                        title: 'Lowest',
                        value: lowest,
                        bgColor: Colors.red[50]!,
                        textColor: Colors.red,
                        date: rates.firstWhere((e) => e.value == lowest).key,
                      ),
                    ],
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
