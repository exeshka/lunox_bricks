import 'package:archi_test/src/core/router/router.gr.dart';
import 'package:archi_test/src/features/menu_catalog/menu_catalog.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class MenuDetailsScreen extends StatelessWidget {
  const MenuDetailsScreen({
    @PathParam('productId') required this.productId,
    super.key,
  });

  final String productId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<MenuCatalogBloc, MenuCatalogState>(
        builder: (context, state) {
          return state.maybeMap(
            success: (state) {
              CatalogProduct? product;

              for (final item in state.products) {
                if (item.id == productId) {
                  product = item;
                  break;
                }
              }

              if (product == null) {
                return const Center(child: Text('Product not found'));
              }

              return Padding(
                padding: const EdgeInsets.all(16),
                child: GestureDetector(
                  onTap: () {
                    context.router.push(MenuDetailsModsRoute());
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.productName,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(product.price.toString()),
                    ],
                  ),
                ),
              );
            },
            loading: (state) {
              return const Center(child: CircularProgressIndicator());
            },
            error: (state) {
              return const Center(child: Text('Error'));
            },
            orElse: () {
              return const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }
}
