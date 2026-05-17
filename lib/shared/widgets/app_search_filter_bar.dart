import 'package:flutter/material.dart';

class AppSearchFilterBar
    extends StatelessWidget {

  final String hint;

  final VoidCallback? onFilterTap;

  // =====================================================
  // ON CHANGED
  // =====================================================

  final ValueChanged<String>? onChanged;

  const AppSearchFilterBar({

    super.key,

    this.hint = 'Search...',

    this.onFilterTap,

    this.onChanged,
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

              boxShadow: [

                BoxShadow(

                  color:
                  Colors.black.withOpacity(
                    0.03,
                  ),

                  blurRadius: 10,

                  offset:
                  const Offset(0, 4),
                ),
              ],
            ),

            child: TextField(

              // =================================================
              // ON CHANGED
              // =================================================

              onChanged: onChanged,

              decoration: InputDecoration(

                hintText: hint,

                prefixIcon:
                const Icon(Icons.search),

                border:
                InputBorder.none,

                enabledBorder:
                InputBorder.none,

                focusedBorder:
                InputBorder.none,

                contentPadding:
                const EdgeInsets.symmetric(
                  vertical: 14,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 14),

        InkWell(

          onTap: onFilterTap,

          borderRadius:
          BorderRadius.circular(14),

          child: Container(

            width: 52,

            height: 52,

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius:
              BorderRadius.circular(14),

              boxShadow: [

                BoxShadow(

                  color:
                  Colors.black.withOpacity(
                    0.03,
                  ),

                  blurRadius: 10,

                  offset:
                  const Offset(0, 4),
                ),
              ],
            ),

            child: const Icon(
              Icons.filter_list,
            ),
          ),
        ),
      ],
    );
  }
}