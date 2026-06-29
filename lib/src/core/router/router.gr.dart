// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:archi_test/src/screens/client/menu/detail/menu_details_mods_screen.dart'
    as _i1;
import 'package:archi_test/src/screens/client/menu/detail/menu_details_screen.dart'
    as _i2;
import 'package:archi_test/src/screens/client/menu/menu_screen.dart' as _i3;
import 'package:archi_test/src/screens/client/menu/menu_shell_screen.dart'
    as _i4;
import 'package:archi_test/src/screens/widgets_gallery/widgets_gallery_screen.dart'
    as _i5;
import 'package:auto_route/auto_route.dart' as _i6;
import 'package:flutter/material.dart' as _i7;

/// generated route for
/// [_i1.MenuDetailsModsScreen]
class MenuDetailsModsRoute extends _i6.PageRouteInfo<void> {
  const MenuDetailsModsRoute({List<_i6.PageRouteInfo>? children})
    : super(MenuDetailsModsRoute.name, initialChildren: children);

  static const String name = 'MenuDetailsModsRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i1.MenuDetailsModsScreen();
    },
  );
}

/// generated route for
/// [_i2.MenuDetailsScreen]
class MenuDetailsRoute extends _i6.PageRouteInfo<MenuDetailsRouteArgs> {
  MenuDetailsRoute({
    required String productId,
    _i7.Key? key,
    List<_i6.PageRouteInfo>? children,
  }) : super(
         MenuDetailsRoute.name,
         args: MenuDetailsRouteArgs(productId: productId, key: key),
         rawPathParams: {'productId': productId},
         initialChildren: children,
       );

  static const String name = 'MenuDetailsRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<MenuDetailsRouteArgs>(
        orElse: () =>
            MenuDetailsRouteArgs(productId: pathParams.getString('productId')),
      );
      return _i2.MenuDetailsScreen(productId: args.productId, key: args.key);
    },
  );
}

class MenuDetailsRouteArgs {
  const MenuDetailsRouteArgs({required this.productId, this.key});

  final String productId;

  final _i7.Key? key;

  @override
  String toString() {
    return 'MenuDetailsRouteArgs{productId: $productId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MenuDetailsRouteArgs) return false;
    return productId == other.productId && key == other.key;
  }

  @override
  int get hashCode => productId.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i3.MenuScreen]
class MenuRoute extends _i6.PageRouteInfo<void> {
  const MenuRoute({List<_i6.PageRouteInfo>? children})
    : super(MenuRoute.name, initialChildren: children);

  static const String name = 'MenuRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i3.MenuScreen();
    },
  );
}

/// generated route for
/// [_i4.MenuShellScreen]
class MenuShellRoute extends _i6.PageRouteInfo<void> {
  const MenuShellRoute({List<_i6.PageRouteInfo>? children})
    : super(MenuShellRoute.name, initialChildren: children);

  static const String name = 'MenuShellRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return _i6.WrappedRoute(child: const _i4.MenuShellScreen());
    },
  );
}

/// generated route for
/// [_i5.WidgetsGalleryScreen]
class WidgetsGalleryRoute extends _i6.PageRouteInfo<void> {
  const WidgetsGalleryRoute({List<_i6.PageRouteInfo>? children})
    : super(WidgetsGalleryRoute.name, initialChildren: children);

  static const String name = 'WidgetsGalleryRoute';

  static _i6.PageInfo page = _i6.PageInfo(
    name,
    builder: (data) {
      return const _i5.WidgetsGalleryScreen();
    },
  );
}
