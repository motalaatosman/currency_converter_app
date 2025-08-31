import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/single_child_widget.dart';

import '../../features/currency/presentation/bloc/currency_bloc.dart';
import '../../features/currency/presentation/bloc/currency_event.dart';
import '../../injection_container.dart';


List<SingleChildWidget> blocs = [...independentServices];

List<SingleChildWidget> independentServices = [
  BlocProvider<CurrencyBloc>(
    create: (_) => sl<CurrencyBloc>()..add(LoadCurrenciesEvent()),
  ),
];
