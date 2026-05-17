import 'package:flutter/material.dart';

import 'app_chip.dart';

class AppPackageCard
    extends StatelessWidget {

  final String title;

  final String category;

  final String price;

  final String description;

  const AppPackageCard({

    super.key,

    required this.title,

    required this.category,

    required this.price,

    required this.description,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(22),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(22),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Row(

            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              Expanded(

                child: Text(

                  title,

                  style: const TextStyle(

                    fontSize: 18,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),

              AppChip(
                text: category,
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(

            description,

            style: const TextStyle(
              color: Colors.grey,
            ),
          ),

          const Spacer(),

          Text(

            price,

            style: const TextStyle(

              color: Colors.deepPurple,

              fontWeight:
              FontWeight.bold,

              fontSize: 26,
            ),
          ),
        ],
      ),
    );
  }
}