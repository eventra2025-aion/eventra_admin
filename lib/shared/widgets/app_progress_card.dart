import 'package:flutter/material.dart';

class AppProgressCard
    extends StatelessWidget {

  final String title;

  final double progress;

  final String value;

  const AppProgressCard({

    super.key,

    required this.title,

    required this.progress,

    required this.value,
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

              Text(

                title,

                style: const TextStyle(

                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              Text(

                value,

                style: const TextStyle(

                  color: Colors.grey,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          ClipRRect(

            borderRadius:
            BorderRadius.circular(20),

            child: LinearProgressIndicator(

              value: progress,

              minHeight: 10,

              backgroundColor:
              Colors.grey.shade200,

              color:
              const Color(0xFF4F46E5),
            ),
          ),
        ],
      ),
    );
  }
}