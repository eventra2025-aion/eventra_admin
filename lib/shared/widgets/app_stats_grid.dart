import 'package:flutter/material.dart';

class AppStatsGrid
    extends StatelessWidget {

  final List<Widget> cards;

  const AppStatsGrid({

    super.key,

    required this.cards,
  });

  @override
  Widget build(BuildContext context) {

    return GridView.builder(

      shrinkWrap: true,

      physics:
      const NeverScrollableScrollPhysics(),

      itemCount: cards.length,

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: 4,

        crossAxisSpacing: 20,

        mainAxisSpacing: 20,

        childAspectRatio: 1.5,
      ),

      itemBuilder: (context, index) {

        return cards[index];
      },
    );
  }
}