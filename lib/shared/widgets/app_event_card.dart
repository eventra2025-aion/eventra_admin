import 'package:flutter/material.dart';

import 'status_chip.dart';

class AppEventCard
    extends StatelessWidget {

  final String eventName;

  final String location;

  final String date;

  final String status;

  const AppEventCard({

    super.key,

    required this.eventName,

    required this.location,

    required this.date,

    required this.status,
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

              const Icon(

                Icons.event,

                color: Colors.deepPurple,

                size: 28,
              ),

              StatusChip(
                status: status,
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(

            eventName,

            style: const TextStyle(

              fontSize: 20,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Row(

            children: [

              const Icon(

                Icons.location_on_outlined,

                size: 16,

                color: Colors.grey,
              ),

              const SizedBox(width: 6),

              Text(location),
            ],
          ),

          const SizedBox(height: 8),

          Row(

            children: [

              const Icon(

                Icons.calendar_month,

                size: 16,

                color: Colors.grey,
              ),

              const SizedBox(width: 6),

              Text(date),
            ],
          ),
        ],
      ),
    );
  }
}