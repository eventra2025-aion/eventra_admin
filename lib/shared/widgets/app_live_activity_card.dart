import 'package:flutter/material.dart';

class AppLiveActivityCard
    extends StatelessWidget {

  final String title;

  final String activity;

  final String time;

  const AppLiveActivityCard({

    super.key,

    required this.title,

    required this.activity,

    required this.time,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Row(

        children: [

          Container(

            width: 12,

            height: 12,

            decoration:
            const BoxDecoration(

              color: Colors.green,

              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  title,

                  style: const TextStyle(

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(

                  activity,

                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          Text(

            time,

            style: const TextStyle(

              color: Colors.grey,

              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}