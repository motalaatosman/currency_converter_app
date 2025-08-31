import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

import 'app.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init Hive
  await Hive.initFlutter();
  final currencyBox = await Hive.openBox('currencyBox');

  // Init Dependency Injection
  await di.init(currencyBox);
  runApp(const MyApp());
}


