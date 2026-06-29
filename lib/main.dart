import 'package:archi_test/global_blocs.dart';
import 'package:archi_test/src/core/di/di.dart';
import 'package:flutter/material.dart';
import 'package:swiftuikit/swiftuikit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  ScreenRadiusService.instance.initialize();
  runApp(const GlobalBlocs());
}
