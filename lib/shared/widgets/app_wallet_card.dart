import 'package:flutter/material.dart';

class AppWalletCard
    extends StatelessWidget {

  final String balance;

  final String rewards;

  const AppWalletCard({

    super.key,

    required this.balance,

    required this.rewards,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(24),

      decoration: BoxDecoration(

        gradient: const LinearGradient(

          colors: [

            Color(0xFF4F46E5),

            Color(0xFF7C3AED),
          ],
        ),

        borderRadius:
        BorderRadius.circular(24),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          const Row(

            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              Text(

                'Wallet Balance',

                style: TextStyle(

                  color: Colors.white70,
                ),
              ),

              Icon(

                Icons.account_balance_wallet,

                color: Colors.white,
              ),
            ],
          ),

          const SizedBox(height: 26),

          Text(

            balance,

            style: const TextStyle(

              color: Colors.white,

              fontSize: 34,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          Text(

            rewards,

            style: const TextStyle(

              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}