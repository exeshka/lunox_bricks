import 'package:flutter/material.dart';

import 'global_blocs.dart';
import 'src/core/di/di.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const GlobalBlocs());
}
