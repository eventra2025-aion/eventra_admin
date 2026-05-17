// =======================================================
// app_section_card.dart
// =======================================================

import 'package:flutter/material.dart';

import 'app_textfield.dart';

class AppSectionCard
    extends StatelessWidget {

  // =====================================================
  // BASIC
  // =====================================================

  final String title;

  final String? label;

  final Widget child;

  final Widget? action;

  // =====================================================
  // STYLE
  // =====================================================

  final EdgeInsetsGeometry padding;

  final bool showDivider;

  final Color backgroundColor;

  final double borderRadius;

  // =====================================================
  // SEARCH FIELD
  // =====================================================

  final bool showTextField;

  final String? textFieldHint;

  final TextEditingController?
  textController;

  final void Function(String)?
  onChanged;

  // =====================================================
  // PREFERENCES
  // =====================================================

  final bool showPreferences;

  final String? preferredLanguage;

  final String? preferredCurrency;

  final bool? notificationEmail;

  final bool? notificationSms;

  final bool? notificationPush;

  // =====================================================
  // CONSTRUCTOR
  // =====================================================

  const AppSectionCard({

    super.key,

    required this.title,

    this.label,

    required this.child,

    this.action,

    this.padding =
    const EdgeInsets.all(24),

    this.showDivider = false,

    this.backgroundColor =
        Colors.white,

    this.borderRadius = 22,

    // SEARCH
    this.showTextField = false,

    this.textFieldHint,

    this.textController,

    this.onChanged,

    // PREFERENCES
    this.showPreferences = false,

    this.preferredLanguage,

    this.preferredCurrency,

    this.notificationEmail,

    this.notificationSms,

    this.notificationPush,
  });

  // =====================================================
  // UI
  // =====================================================

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      padding: padding,

      decoration: BoxDecoration(

        color: backgroundColor,

        borderRadius:
        BorderRadius.circular(
          borderRadius,
        ),

        border: Border.all(
          color:
          Colors.grey.shade200,
        ),

        boxShadow: [

          BoxShadow(

            color:
            Colors.black.withOpacity(
              0.03,
            ),

            blurRadius: 20,

            offset:
            const Offset(0, 10),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          // ===========================================
          // HEADER
          // ===========================================

          Row(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Expanded(

                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

                  children: [

                    Text(

                      title,

                      style:
                      const TextStyle(

                        fontSize: 20,

                        fontWeight:
                        FontWeight.bold,

                        color:
                        Color(0xFF111827),
                      ),
                    ),

                    if (label != null)
                      ...[

                        const SizedBox(
                          height: 8,
                        ),

                        Text(

                          label!,

                          style: TextStyle(

                            color:
                            Colors.grey
                                .shade600,

                            fontSize: 14,

                            height: 1.6,
                          ),
                        ),
                      ],
                  ],
                ),
              ),

              if (action != null)
                action!,
            ],
          ),

          // ===========================================
          // SEARCH
          // ===========================================

          if (showTextField)
            ...[

              const SizedBox(
                height: 22,
              ),

              AppTextField(

                hintText:
                textFieldHint ??
                    'Search...',

                controller:
                textController,

                prefixIcon:
                Icons.search,

                onChanged:
                onChanged,
              ),
            ],

          // ===========================================
          // PREFERENCES
          // ===========================================

          if (showPreferences)
            ...[

              const SizedBox(
                height: 24,
              ),

              Divider(
                color:
                Colors.grey.shade200,
              ),

              const SizedBox(
                height: 24,
              ),

              _preferenceTile(

                icon:
                Icons.language,

                title:
                'Preferred Language',

                value:
                preferredLanguage ??
                    '-',
              ),

              const SizedBox(
                height: 16,
              ),

              _preferenceTile(

                icon:
                Icons.currency_rupee,

                title:
                'Preferred Currency',

                value:
                preferredCurrency ??
                    '-',
              ),

              const SizedBox(
                height: 24,
              ),

              _switchTile(

                title:
                'Notification Email',

                value:
                notificationEmail ??
                    false,
              ),

              const SizedBox(
                height: 14,
              ),

              _switchTile(

                title:
                'Notification SMS',

                value:
                notificationSms ??
                    false,
              ),

              const SizedBox(
                height: 14,
              ),

              _switchTile(

                title:
                'Notification Push',

                value:
                notificationPush ??
                    false,
              ),
            ],

          if (showDivider)
            ...[

              const SizedBox(
                height: 20,
              ),

              Divider(
                color:
                Colors.grey.shade200,
              ),
            ],

          const SizedBox(
            height: 22,
          ),

          child,
        ],
      ),
    );
  }

  // =====================================================
  // PREFERENCE TILE
  // =====================================================

  Widget _preferenceTile({

    required IconData icon,

    required String title,

    required String value,
  }) {

    return Container(

      padding:
      const EdgeInsets.all(16),

      decoration: BoxDecoration(

        color:
        Colors.grey.shade50,

        borderRadius:
        BorderRadius.circular(16),
      ),

      child: Row(

        children: [

          Container(

            width: 44,

            height: 44,

            decoration: BoxDecoration(

              color:
              Colors.deepPurple
                  .withOpacity(0.1),

              borderRadius:
              BorderRadius.circular(
                12,
              ),
            ),

            child: Icon(

              icon,

              color:
              Colors.deepPurple,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment
                  .start,

              children: [

                Text(

                  title,

                  style: TextStyle(

                    color:
                    Colors.grey.shade600,

                    fontSize: 13,
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),

                Text(

                  value,

                  style:
                  const TextStyle(

                    fontWeight:
                    FontWeight.bold,

                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // SWITCH TILE
  // =====================================================

  Widget _switchTile({

    required String title,

    required bool value,
  }) {

    return Container(

      padding:
      const EdgeInsets.symmetric(

        horizontal: 16,

        vertical: 14,
      ),

      decoration: BoxDecoration(

        color:
        Colors.grey.shade50,

        borderRadius:
        BorderRadius.circular(
          16,
        ),
      ),

      child: Row(

        children: [

          Expanded(

            child: Text(

              title,

              style:
              const TextStyle(

                fontWeight:
                FontWeight.w600,

                fontSize: 14,
              ),
            ),
          ),

          Switch(

            value: value,

            onChanged: (_) {},
          ),
        ],
      ),
    );
  }
}