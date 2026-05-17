import 'package:flutter/material.dart';

class AppReviewCard
    extends StatelessWidget {

  final String customerName;

  final String review;

  final double rating;

  const AppReviewCard({

    super.key,

    required this.customerName,

    required this.review,

    required this.rating,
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

            children: [

              const CircleAvatar(

                backgroundColor:
                Color(0xFF4F46E5),

                child: Icon(

                  Icons.person,

                  color: Colors.white,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(

                child: Text(

                  customerName,

                  style: const TextStyle(

                    fontWeight:
                    FontWeight.bold,

                    fontSize: 16,
                  ),
                ),
              ),

              Row(

                children: List.generate(

                  5,

                      (index) {

                    return Icon(

                      index < rating

                          ? Icons.star

                          : Icons.star_border,

                      color: Colors.orange,

                      size: 18,
                    );
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(

            review,

            style: const TextStyle(

              color: Colors.black87,

              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}