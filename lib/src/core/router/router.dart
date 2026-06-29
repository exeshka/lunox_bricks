import 'package:archi_test/src/core/router/app_paths.dart';
import 'package:archi_test/src/core/router/router.gr.dart';
import 'package:archi_test/src/screens/client/menu/detail/menu_details_mods_screen.dart';
import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:swiftuikit/swiftuikit.dart';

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
    SwiftPageAutoRoute(
      path: AppPaths.menu,
      page: MenuShellRoute.page,
      children: [
        SwiftPageAutoRoute(path: '', initial: true, page: MenuRoute.page),
        SwiftPageAutoRoute(
          path: AppPaths.menuDetails,
          page: MenuDetailsRoute.page,
        ),
        SwiftSheetAutoRoute(page: MenuDetailsModsRoute.page),
      ],
    ),
  ];
}
