import 'package:flutter/material.dart';

class AppServiceCard
    extends StatelessWidget {

  final String title;

  final String vendor;

  final String category;

  final String price;

  final IconData icon;

  const AppServiceCard({

    super.key,

    required this.title,

    required this.vendor,

    required this.category,

    required this.price,

    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(22),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Container(

            padding:
            const EdgeInsets.all(14),

            decoration: BoxDecoration(

              color:
              Colors.deepPurple
                  .withOpacity(0.12),

              borderRadius:
              BorderRadius.circular(
                16,
              ),
            ),

            child: Icon(

              icon,

              color: Colors.deepPurple,
            ),
          ),

          const SizedBox(height: 20),

          Text(

            title,

            style: const TextStyle(

              fontWeight:
              FontWeight.bold,

              fontSize: 18,
            ),
          ),

          const SizedBox(height: 6),

          Text(

            vendor,

            style: const TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 12),

          Text(

            category,

            style: const TextStyle(

              color: Colors.deepPurple,

              fontWeight:
              FontWeight.w600,
            ),
          ),

          const Spacer(),

          Text(

            price,

            style: const TextStyle(

              fontSize: 24,

              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}