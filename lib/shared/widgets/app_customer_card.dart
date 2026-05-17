import 'package:flutter/material.dart';

import 'app_avatar.dart';
import 'status_chip.dart';

class AppCustomerCard
    extends StatelessWidget {

  final String name;

  final String customerType;

  final String location;

  final String phone;

  final String bookings;

  final String status;

  final bool verified;

  const AppCustomerCard({

    super.key,

    required this.name,

    required this.customerType,

    required this.location,

    required this.phone,

    required this.bookings,

    required this.status,

    this.verified = false,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(18),

      margin:
      const EdgeInsets.only(
        bottom: 14,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Row(

        children: [

          const AppAvatar(),

          const SizedBox(width: 16),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Row(

                  children: [

                    Text(

                      name,

                      style:
                      const TextStyle(

                        fontSize: 16,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    if (verified) ...[

                      const SizedBox(
                        width: 8,
                      ),

                      const Icon(

                        Icons.verified,

                        size: 18,

                        color:
                        Colors.blue,
                      ),
                    ],
                  ],
                ),

                const SizedBox(height: 4),

                Text(

                  customerType,

                  style: const TextStyle(
                    color: Colors.grey,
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

                    const SizedBox(width: 4),

                    Text(location),
                  ],
                ),

                const SizedBox(height: 6),

                Row(

                  children: [

                    const Icon(

                      Icons.call_outlined,

                      size: 16,

                      color: Colors.grey,
                    ),

                    const SizedBox(width: 4),

                    Text(phone),
                  ],
                ),
              ],
            ),
          ),

          Column(

            crossAxisAlignment:
            CrossAxisAlignment.end,

            children: [

              Text(

                bookings,

                style: const TextStyle(

                  fontWeight:
                  FontWeight.bold,

                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 12),

              StatusChip(
                status: status,
              ),
            ],
          ),
        ],
      ),
    );
  }
}