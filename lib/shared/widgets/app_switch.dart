import 'package:flutter/material.dart';

class AppSwitch extends StatelessWidget {

  final String title;

  final String? subtitle;

  final bool value;

  final ValueChanged<bool>
  onChanged;

  const AppSwitch({

    super.key,

    required this.title,

    this.subtitle,

    required this.value,

    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(18),
      ),

      child: Row(

        children: [

          // =============================================
          // TEXT AREA
          // =============================================

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  title,

                  style: const TextStyle(

                    fontSize: 15,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                if (subtitle != null)
                  ...[

                    const SizedBox(
                      height: 6,
                    ),

                    Text(

                      subtitle!,

                      style: TextStyle(

                        color:
                        Colors.grey
                            .shade600,

                        height: 1.5,
                      ),
                    ),
                  ],
              ],
            ),
          ),

          const SizedBox(width: 20),

          // =============================================
          // SWITCH
          // =============================================

          Switch(

            value: value,

            activeColor:
            const Color(
              0xFF4F46E5,
            ),

            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}