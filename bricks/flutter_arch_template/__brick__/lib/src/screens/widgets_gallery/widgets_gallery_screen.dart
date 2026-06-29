import 'package:auto_route/annotations.dart';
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
              return Container(height: 150, color: Colors.primaries[index & 2]);
            },
          ),
        ],
      ),
    );
  }
}
