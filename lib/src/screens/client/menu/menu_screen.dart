import 'package:archi_test/src/features/menu_catalog/menu_catalog.dart';
import 'package:archi_test/src/core/router/router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:dynamic_height_grid_view/dynamic_height_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BlocBuilder<MenuCatalogBloc, MenuCatalogState>(
            builder: (context, state) {
              return state.maybeMap(
                orElse: () {
                  return SliverToBoxAdapter(child: SizedBox());
                },

                loading: (value) {
                  return SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                },

                error: (value) {
                  return SliverFillRemaining(
                    child: Center(child: Text("Error")),
                  );
                },

                success: (value) {
                  return SliverDynamicHeightGridView(
                    itemCount: value.products.length,
                    crossAxisCount: 2,
                    builder: (context, index) {
                      final item = value.products[index];
                      return GestureDetector(
                        onTap: () {
                          context.router.push(
                            MenuDetailsRoute(productId: item.id),
                          );
                        },
                        child: Column(
                          children: [
                            Text(item.productName),
                            Text(item.price.toString()),
                          ],
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
