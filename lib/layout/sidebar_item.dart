// =======================================================
// sidebar_item.dart
// =======================================================

import 'package:flutter/material.dart';

class SidebarItem
    extends StatelessWidget {

  final String title;

  final VoidCallback onTap;

  final bool selected;

  const SidebarItem({

    super.key,

    required this.title,

    required this.onTap,

    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(

      onTap: onTap,

      borderRadius:
      BorderRadius.circular(12),

      child: Container(

        margin:
        const EdgeInsets.only(
          bottom: 6,
        ),

        padding:
        const EdgeInsets.symmetric(

          horizontal: 14,

          vertical: 12,
        ),

        decoration: BoxDecoration(

          color: selected

              ? const Color(
            0xFF4F46E5,
          )

              : Colors.transparent,

          borderRadius:
          BorderRadius.circular(
            12,
          ),
        ),

        child: Text(

          title,

          style: TextStyle(

            color: selected

                ? Colors.white

                : Colors.white70,

            fontWeight:
            FontWeight.w600,
          ),
        ),
      ),
    );
  }
}