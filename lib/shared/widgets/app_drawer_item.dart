import 'package:flutter/material.dart';

class AppDrawerItem
    extends StatelessWidget {

  final String title;

  final IconData icon;

  final bool selected;

  final VoidCallback onTap;

  const AppDrawerItem({

    super.key,

    required this.title,

    required this.icon,

    required this.selected,

    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(

      borderRadius:
      BorderRadius.circular(14),

      onTap: onTap,

      child: Container(

        padding:
        const EdgeInsets.symmetric(

          horizontal: 16,

          vertical: 14,
        ),

        decoration: BoxDecoration(

          color: selected

              ? const Color(
            0xFF4F46E5,
          )

              : Colors.transparent,

          borderRadius:
          BorderRadius.circular(
            14,
          ),
        ),

        child: Row(

          children: [

            Icon(

              icon,

              color: selected

                  ? Colors.white

                  : Colors.black87,
            ),

            const SizedBox(width: 14),

            Text(

              title,

              style: TextStyle(

                color: selected

                    ? Colors.white

                    : Colors.black87,

                fontWeight:
                FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}