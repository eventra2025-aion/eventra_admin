import 'package:flutter/material.dart';

class AppImageViewer
    extends StatelessWidget {

  final String imageUrl;

  const AppImageViewer({

    super.key,

    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {

    return Dialog(

      backgroundColor:
      Colors.transparent,

      child: ClipRRect(

        borderRadius:
        BorderRadius.circular(24),

        child: InteractiveViewer(

          child: Image.network(
            imageUrl,
          ),
        ),
      ),
    );
  }
}