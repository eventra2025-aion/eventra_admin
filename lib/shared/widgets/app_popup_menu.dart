import 'package:flutter/material.dart';

class AppPopupMenu extends StatelessWidget {

  final List<PopupMenuEntry>
  items;

  final IconData icon;

  const AppPopupMenu({

    super.key,

    required this.items,

    this.icon = Icons.more_vert,
  });

  @override
  Widget build(BuildContext context) {

    return PopupMenuButton(

      icon: Icon(icon),

      shape: RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(16),
      ),

      itemBuilder:
          (context) => items,
    );
  }
}