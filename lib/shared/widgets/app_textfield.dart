import 'package:flutter/material.dart';

class AppTextField
    extends StatelessWidget {

  final String? label;

  final String hintText;

  final TextEditingController?
  controller;

  final IconData? prefixIcon;

  final bool obscureText;

  final int maxLines;

  final TextInputType?
  keyboardType;

  final bool enabled;

  final void Function(String)?
  onChanged;

  const AppTextField({

    super.key,

    this.label,

    required this.hintText,

    this.controller,

    this.prefixIcon,

    this.obscureText = false,

    this.maxLines = 1,

    this.keyboardType,

    this.enabled = true,

    this.onChanged,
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
        // TEXT FIELD
        // =============================================

        TextField(

          controller: controller,

          obscureText: obscureText,

          maxLines:
          obscureText ? 1 : maxLines,

          keyboardType:
          keyboardType,

          enabled: enabled,

          onChanged: onChanged,

          style: const TextStyle(

            fontSize: 14,

            color:
            Color(0xFF111827),
          ),

          decoration: InputDecoration(

            hintText: hintText,

            hintStyle: TextStyle(

              color:
              Colors.grey.shade500,
            ),

            prefixIcon:

            prefixIcon != null

                ? Icon(

              prefixIcon,

              color:
              Colors.grey
                  .shade600,
            )

                : null,

            filled: true,

            fillColor: Colors.white,

            contentPadding:
            const EdgeInsets.symmetric(

              horizontal: 18,

              vertical: 18,
            ),

            border:
            OutlineInputBorder(

              borderRadius:
              BorderRadius.circular(
                16,
              ),

              borderSide:
              BorderSide.none,
            ),

            enabledBorder:
            OutlineInputBorder(

              borderRadius:
              BorderRadius.circular(
                16,
              ),

              borderSide: BorderSide(

                color:
                Colors.grey
                    .shade200,
              ),
            ),

            focusedBorder:
            OutlineInputBorder(

              borderRadius:
              BorderRadius.circular(
                16,
              ),

              borderSide:
              const BorderSide(

                color:
                Color(
                  0xFF4F46E5,
                ),

                width: 1.4,
              ),
            ),

            disabledBorder:
            OutlineInputBorder(

              borderRadius:
              BorderRadius.circular(
                16,
              ),

              borderSide: BorderSide(

                color:
                Colors.grey
                    .shade100,
              ),
            ),
          ),
        ),
      ],
    );
  }
}