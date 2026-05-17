import 'package:flutter/material.dart';

import 'status_chip.dart';

class AppVendorCard
    extends StatelessWidget {

  final String vendorName;

  final String category;

  final String rating;

  final String status;

  const AppVendorCard({

    super.key,

    required this.vendorName,

    required this.category,

    required this.rating,

    required this.status,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Row(

            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              const CircleAvatar(

                backgroundColor:
                Color(0xFF4F46E5),

                child: Icon(

                  Icons.store,

                  color: Colors.white,
                ),
              ),

              StatusChip(
                status: status,
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(

            vendorName,

            style: const TextStyle(

              fontWeight:
              FontWeight.bold,

              fontSize: 18,
            ),
          ),

          const SizedBox(height: 6),

          Text(

            category,

            style: const TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 16),

          Row(

            children: [

              const Icon(

                Icons.star,

                color: Colors.orange,

                size: 18,
              ),

              const SizedBox(width: 6),

              Text(rating),
            ],
          ),
        ],
      ),
    );
  }
}