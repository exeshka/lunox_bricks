import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:swiftuikit/swiftuikit.dart';

import 'app_paths.dart';
import 'router.gr.dart';

@lazySingleton
@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    SwiftPageAutoRoute(
      path: AppPaths.widgetsGallery,
      initial: true,
      page: WidgetsGalleryRoute.page,
    ),
  ];
}
