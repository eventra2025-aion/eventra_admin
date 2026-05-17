import 'package:flutter/material.dart';

class AppListTile extends StatelessWidget {

  final Widget? leading;

  final String title;

  final String? subtitle;

  final Widget? trailing;

  final VoidCallback? onTap;

  const AppListTile({

    super.key,

    this.leading,

    required this.title,

    this.subtitle,

    this.trailing,

    this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return ListTile(

      leading: leading,

      title: Text(

        title,

        style: const TextStyle(

          fontWeight:
          FontWeight.w600,
        ),
      ),

      subtitle:

      subtitle != null

          ? Text(subtitle!)

          : null,

      trailing: trailing,

      onTap: onTap,
    );
  }
}