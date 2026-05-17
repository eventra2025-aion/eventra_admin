import 'package:flutter/material.dart';

class AppFormSection
    extends StatelessWidget {

  final String title;

  final Widget child;

  const AppFormSection({

    super.key,

    required this.title,

    required this.child,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(24),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(22),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(

            title,

            style: const TextStyle(

              fontSize: 20,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 24),

          child,
        ],
      ),
    );
  }
}