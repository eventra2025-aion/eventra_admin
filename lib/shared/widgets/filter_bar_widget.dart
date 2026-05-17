import 'package:flutter/material.dart';

class FilterBarWidget extends StatelessWidget {

  final List<String> filters;

  final String selectedFilter;

  final ValueChanged<String>
  onSelected;

  const FilterBarWidget({

    super.key,

    required this.filters,

    required this.selectedFilter,

    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      height: 42,

      child: ListView.separated(

        scrollDirection:
        Axis.horizontal,

        itemCount: filters.length,

        separatorBuilder:
            (context, index) =>
        const SizedBox(width: 10),

        itemBuilder: (context, index) {

          final filter =
          filters[index];

          final isSelected =
              filter ==
                  selectedFilter;

          return GestureDetector(

            onTap: () {

              onSelected(filter);
            },

            child: Container(

              padding:
              const EdgeInsets.symmetric(

                horizontal: 18,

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
        },
      ),
    );
  }
}