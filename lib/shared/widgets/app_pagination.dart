import 'package:flutter/material.dart';

class AppPagination extends StatelessWidget {

  final int currentPage;

  final int totalPages;

  final VoidCallback onPrevious;

  final VoidCallback onNext;

  const AppPagination({

    super.key,

    required this.currentPage,

    required this.totalPages,

    required this.onPrevious,

    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      mainAxisAlignment:
      MainAxisAlignment.end,

      children: [

        IconButton(

          onPressed:
          currentPage > 1
              ? onPrevious
              : null,

          icon: const Icon(
            Icons.chevron_left,
          ),
        ),

        Container(

          padding:
          const EdgeInsets.symmetric(

            horizontal: 18,

            vertical: 10,
          ),

          decoration: BoxDecoration(

            color: Colors.white,

            borderRadius:
            BorderRadius.circular(12),
          ),

          child: Text(

            '$currentPage / $totalPages',

            style: const TextStyle(

              fontWeight:
              FontWeight.w600,
            ),
          ),
        ),

        IconButton(

          onPressed:
          currentPage < totalPages
              ? onNext
              : null,

          icon: const Icon(
            Icons.chevron_right,
          ),
        ),
      ],
    );
  }
}