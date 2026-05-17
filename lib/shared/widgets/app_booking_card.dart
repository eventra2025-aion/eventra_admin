import 'package:flutter/material.dart';

import 'status_chip.dart';

class AppBookingCard
    extends StatelessWidget {

  final String bookingId;

  final String customerName;

  final String event;

  final String status;

  final String amount;

  const AppBookingCard({

    super.key,

    required this.bookingId,

    required this.customerName,

    required this.event,

    required this.status,

    required this.amount,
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

          Row(

            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              Text(

                bookingId,

                style: const TextStyle(

                  fontWeight:
                  FontWeight.bold,

                  fontSize: 16,
                ),
              ),

              StatusChip(
                status: status,
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(

            customerName,

            style: const TextStyle(

              fontSize: 18,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(

            event,

            style: const TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 18),

          Text(

            amount,

            style: const TextStyle(

              color: Colors.deepPurple,

              fontWeight:
              FontWeight.bold,

              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}