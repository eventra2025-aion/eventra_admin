import 'package:flutter/material.dart';

class AppActionCard
    extends StatelessWidget {

  final String title;

  final IconData icon;

  final VoidCallback onTap;

  const AppActionCard({

    super.key,

    required this.title,

    required this.icon,

    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(

      borderRadius:
      BorderRadius.circular(20),

      onTap: onTap,

      child: Container(

        padding:
        const EdgeInsets.all(20),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius:
          BorderRadius.circular(
            20,
          ),
        ),

        child: Row(

          children: [

            Container(

              padding:
              const EdgeInsets.all(12),

              decoration: BoxDecoration(

                color:
                Colors.deepPurple
                    .withOpacity(0.12),

                borderRadius:
                BorderRadius.circular(
                  14,
                ),
              ),

              child: Icon(
                icon,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(

              child: Text(

                title,

                style: const TextStyle(

                  fontWeight:
                  FontWeight.w600,

                  fontSize: 15,
                ),
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}