import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {

  final String title;

  final String value;

  final IconData icon;

  const StatCard({

    super.key,

    required this.title,

    required this.value,

    required this.icon,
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

        boxShadow: [

          BoxShadow(

            color:
            Colors.black.withOpacity(
              0.03,
            ),

            blurRadius: 20,

            offset:
            const Offset(0, 8),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Container(

            padding:
            const EdgeInsets.all(12),

            decoration: BoxDecoration(

              color:
              Colors.deepPurple
                  .withOpacity(0.1),

              borderRadius:
              BorderRadius.circular(
                14,
              ),
            ),

            child: Icon(

              icon,

              color:
              Colors.deepPurple,
            ),
          ),

          const SizedBox(height: 20),

          Text(

            value,

            style: const TextStyle(

              fontSize: 28,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(

            title,

            style: const TextStyle(

              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}