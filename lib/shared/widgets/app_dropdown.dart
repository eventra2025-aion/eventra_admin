import 'package:flutter/material.dart';

class AppDropdown extends StatelessWidget {

  final String? label;

  final String? hint;

  final List<String> items;

  final String? value;

  final void Function(String?)
  onChanged;

  const AppDropdown({

    super.key,

    this.label,

    this.hint,

    required this.items,

    required this.onChanged,

    this.value,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        // =============================================
        // LABEL
        // =============================================

        if (label != null)
          ...[

            Text(

              label!,

              style: const TextStyle(

                fontSize: 14,

                fontWeight:
                FontWeight.w600,

                color:
                Color(0xFF111827),
              ),
            ),

            const SizedBox(height: 10),
          ],

        // =============================================
        // DROPDOWN
        // =============================================

        Container(

          padding:
          const EdgeInsets.symmetric(
            horizontal: 16,
          ),

          decoration: BoxDecoration(

            color: Colors.white,

            borderRadius:
            BorderRadius.circular(16),

            border: Border.all(

              color:
              Colors.grey.shade200,
            ),
          ),

          child: DropdownButtonHideUnderline(

            child: DropdownButton<String>(

              value: value,

              isExpanded: true,

              borderRadius:
              BorderRadius.circular(
                16,
              ),

              dropdownColor:
              Colors.white,

              hint: hint != null

                  ? Text(
                hint!,
              )

                  : null,

              icon: const Icon(
                Icons.keyboard_arrow_down,
              ),

              items: items.map((item) {

                return DropdownMenuItem(

                  value: item,

                  child: Text(

                    item,

                    style:
                    const TextStyle(

                      fontSize: 14,
                    ),
                  ),
                );

              }).toList(),

              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}