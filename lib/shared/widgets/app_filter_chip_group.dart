import 'package:flutter/material.dart';

class AppFilterChipGroup
    extends StatelessWidget {

  final List<String> filters;

  final String selected;

  final Function(String) onSelected;

  const AppFilterChipGroup({

    super.key,

    required this.filters,

    required this.selected,

    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {

    return Wrap(

      spacing: 10,

      runSpacing: 10,

      children: filters.map((filter) {

        final isSelected =
            selected == filter;

        return GestureDetector(

          onTap: () {

            onSelected(filter);
          },

          child: Container(

            padding:
            const EdgeInsets.symmetric(

              horizontal: 16,

              vertical: 10,
            ),

            decoration: BoxDecoration(

              color: isSelected

                  ? const Color(
                0xFF4F46E5,
              )

                  : Colors.white,

              borderRadius:
              BorderRadius.circular(
                30,
              ),
            ),

            child: Text(

              filter,

              style: TextStyle(

                color: isSelected

                    ? Colors.white

                    : Colors.black87,

                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),
        );

      }).toList(),
    );
  }
}