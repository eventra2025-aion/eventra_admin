import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {

  final String hintText;

  final TextEditingController? controller;

  final ValueChanged<String>? onChanged;

  final VoidCallback? onFilterTap;

  const SearchBarWidget({

    super.key,

    this.hintText = 'Search...',

    this.controller,

    this.onChanged,

    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      children: [

        Expanded(

          child: Container(

            height: 52,

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius:
              BorderRadius.circular(14),
            ),

            child: TextField(

              controller: controller,

              onChanged: onChanged,

              decoration: InputDecoration(

                hintText: hintText,

                prefixIcon:
                const Icon(Icons.search),

                border:
                InputBorder.none,

                contentPadding:
                const EdgeInsets.symmetric(
                  vertical: 14,
                ),
              ),
            ),
          ),
        ),

        if (onFilterTap != null) ...[

          const SizedBox(width: 14),

          InkWell(

            onTap: onFilterTap,

            borderRadius:
            BorderRadius.circular(14),

            child: Container(

              height: 52,

              width: 52,

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius:
                BorderRadius.circular(14),
              ),

              child: const Icon(
                Icons.filter_list,
              ),
            ),
          ),
        ],
      ],
    );
  }
}