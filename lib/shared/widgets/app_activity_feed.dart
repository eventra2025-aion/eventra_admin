import 'package:flutter/material.dart';

import 'activity_tile.dart';

class AppActivityFeed
    extends StatelessWidget {

  final List<Map<String, String>>
  activities;

  const AppActivityFeed({

    super.key,

    required this.activities,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      children: activities.map((item) {

        return ActivityTile(

          title:
          item['title'] ?? '',

          subtitle:
          item['subtitle'] ?? '',

          time:
          item['time'],
        );

      }).toList(),
    );
  }
}