import 'package:currency_converter_app/core/routing/route_name.dart';
import 'package:currency_converter_app/core/theme/colors_manager.dart';
import 'package:currency_converter_app/core/utils/base_widgets/base_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/helpers/tools.dart';
import '../../../../core/utils/shared_widgets/custom_app_bar.dart';
import '../bloc/currency_bloc.dart';
import '../bloc/currency_event.dart';
import '../bloc/currency_state.dart';
import '../widgets/currency_card_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String fromCurrency = "USD";
  String toCurrency = "EUR";
  final TextEditingController amountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<CurrencyBloc>().add(LoadCurrenciesEvent());
  }

  void _triggerConversion() {
    final amount = double.tryParse(amountController.text) ?? 0;
    if (amount > 0) {
      context.read<CurrencyBloc>().add(
        ConvertCurrencyEvent(fromCurrency, toCurrency, amount),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      appBar: const CustomAppBar(title: "Currency Converter",),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocConsumer<CurrencyBloc, CurrencyState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              Tools.showToast(context, state.errorMessage ?? '');
            }
          },
          builder: (context, state) {
            final currencies = state.currencies;
            return SingleChildScrollView(
              child: Column(
                children: [
                  CurrencyCardWidget(
                    title: "From",
                    selectedCurrency: fromCurrency,
                    currencies: currencies,
                    onChanged: (val) {
                      setState(() => fromCurrency = val!);
                    },
                    controller: amountController,
                    isEditable: true,
                  ),
                  const SizedBox(height: 16),

                  GestureDetector(
                    onTap: _triggerConversion,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: ColorsManager.primaryColor,
                        shape: BoxShape.circle,
                      ),
                      child: state.isLoading ?
                      const CircularProgressIndicator(
                        color: Colors.white,
                      ) :
                      const Icon(
                        Icons.swap_horiz,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  CurrencyCardWidget(
                    title: "To",
                    selectedCurrency: toCurrency,
                    currencies: currencies,
                    onChanged: (val) {
                      setState(() => toCurrency = val!);
                    },
                  ),
                  const SizedBox(height: 20),
                  Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              state.conversionResult?.toStringAsFixed(2) ?? "",
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Colors.green,
                              ),
                            ),
                            Text(
                              toCurrency,
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        backgroundColor: ColorsManager.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        context.goNamed(
                          RouteName.historical,
                          extra: {
                            'from': fromCurrency,
                            'to': toCurrency,
                          },
                        );
                      },
                      icon: const Icon(Icons.show_chart, color: Colors.white),
                      label: Text(
                        "View Historical Data",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
