import 'package:archi_test/src/core/di/di.dart';
import 'package:archi_test/src/features/menu_catalog/menu_catalog.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class MenuShellScreen extends StatelessWidget implements AutoRouteWrapper {
  const MenuShellScreen({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<MenuCatalogBloc>()..add(.started()),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return const AutoRouter();
  }
}
