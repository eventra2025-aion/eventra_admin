import 'package:flutter/material.dart';

class AppGrid extends StatelessWidget {

  final List<Widget> children;

  final int crossAxisCount;

  const AppGrid({

    super.key,

    required this.children,

    this.crossAxisCount = 4,
  });

  @override
  Widget build(BuildContext context) {

    return GridView.builder(

      shrinkWrap: true,

      physics:
      const NeverScrollableScrollPhysics(),

      itemCount: children.length,

      gridDelegate:
      SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount:
        crossAxisCount,

        crossAxisSpacing: 20,

        mainAxisSpacing: 20,

        childAspectRatio: 1.4,
      ),

      itemBuilder: (context, index) {

        return children[index];
      },
    );
  }
}