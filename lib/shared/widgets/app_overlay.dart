import 'package:flutter/material.dart';

class AppOverlay extends StatelessWidget {

  final Widget child;

  final bool visible;

  const AppOverlay({

    super.key,

    required this.child,

    required this.visible,
  });

  @override
  Widget build(BuildContext context) {

    if (!visible) {
      return child;
    }

    return Stack(

      children: [

        child,

        Positioned.fill(

          child: Container(

            color:
            Colors.black.withOpacity(
              0.4,
            ),

            child: const Center(

              child:
              CircularProgressIndicator(),
            ),
          ),
        ),
      ],
    );
  }
}