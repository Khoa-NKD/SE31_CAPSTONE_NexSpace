import 'package:flutter/material.dart';
import 'package:mobile/app/app.dart';
import 'package:mobile/app/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const App());
}
