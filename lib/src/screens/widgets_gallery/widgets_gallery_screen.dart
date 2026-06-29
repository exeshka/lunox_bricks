import 'package:archi_test/src/core/router/router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class WidgetsGalleryScreen extends StatelessWidget {
  const WidgetsGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverList.builder(
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  context.router.push(const MenuShellRoute());
                },

                child: Container(
                  height: 150,
                  color: Colors.primaries[index & 2],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
