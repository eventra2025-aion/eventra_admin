import 'package:flutter/material.dart';

class ChartCard extends StatelessWidget {

  final String title;

  final String subtitle;

  const ChartCard({

    super.key,

    required this.title,

    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      height: 340,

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

          Text(

            title,

            style: const TextStyle(

              fontSize: 22,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(

            subtitle,

            style: const TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 24),

          Expanded(

            child: Container(

              width: double.infinity,

              decoration: BoxDecoration(

                color:
                const Color(
                  0xFFF5F7FB,
                ),

                borderRadius:
                BorderRadius.circular(
                  18,
                ),
              ),

              child: const Center(

                child: Text(

                  'Chart Area',

                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}