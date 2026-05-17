import 'package:flutter/material.dart';

class AppMediaGrid
    extends StatelessWidget {

  final List<String> images;

  const AppMediaGrid({

    super.key,

    required this.images,
  });

  @override
  Widget build(BuildContext context) {

    return GridView.builder(

      shrinkWrap: true,

      physics:
      const NeverScrollableScrollPhysics(),

      itemCount: images.length,

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: 4,

        crossAxisSpacing: 14,

        mainAxisSpacing: 14,
      ),

      itemBuilder: (context, index) {

        return ClipRRect(

          borderRadius:
          BorderRadius.circular(18),

          child: Image.network(

            images[index],

            fit: BoxFit.cover,
          ),
        );
      },
    );
  }
}