import 'package:flutter/material.dart';

class AppNotificationTile
    extends StatelessWidget {

  final String title;

  final String subtitle;

  final String type;

  final String time;

  final bool unread;

  const AppNotificationTile({

    super.key,

    required this.title,

    required this.subtitle,

    required this.type,

    required this.time,

    this.unread = false,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(18),

      margin:
      const EdgeInsets.only(
        bottom: 14,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(18),
      ),

      child: Row(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          // =============================================
          // STATUS DOT
          // =============================================

          Container(

            width: 12,

            height: 12,

            margin:
            const EdgeInsets.only(
              top: 6,
            ),

            decoration: BoxDecoration(

              color: unread

                  ? Colors.deepPurple

                  : Colors.grey
                  .shade300,

              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 14),

          // =============================================
          // CONTENT
          // =============================================

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                // =========================================
                // HEADER
                // =========================================

                Row(

                  children: [

                    Expanded(

                      child: Text(

                        title,

                        style:
                        const TextStyle(

                          fontWeight:
                          FontWeight.bold,

                          fontSize: 15,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Container(

                      padding:
                      const EdgeInsets
                          .symmetric(

                        horizontal: 10,

                        vertical: 5,
                      ),

                      decoration:
                      BoxDecoration(

                        color:
                        _getTypeColor(type)
                            .withOpacity(
                          0.12,
                        ),

                        borderRadius:
                        BorderRadius.circular(
                          30,
                        ),
                      ),

                      child: Text(

                        type,

                        style: TextStyle(

                          color:
                          _getTypeColor(
                            type,
                          ),

                          fontSize: 11,

                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // =========================================
                // SUBTITLE
                // =========================================

                Text(

                  subtitle,

                  style: TextStyle(

                    color:
                    Colors.grey.shade700,

                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 12),

                // =========================================
                // FOOTER
                // =========================================

                Row(

                  children: [

                    Icon(

                      Icons.access_time,

                      size: 14,

                      color:
                      Colors.grey.shade500,
                    ),

                    const SizedBox(width: 6),

                    Text(

                      time,

                      style: TextStyle(

                        color:
                        Colors.grey
                            .shade500,

                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // TYPE COLOR
  // =====================================================

  Color _getTypeColor(
      String type,
      ) {

    switch (type.toLowerCase()) {

      case 'push notification':
        return Colors.deepPurple;

      case 'email notification':
        return Colors.blue;

      case 'sms notification':
        return Colors.green;

      case 'marketing campaign':
        return Colors.orange;

      case 'security alert':
        return Colors.red;

      case 'system':
        return Colors.teal;

      default:
        return Colors.grey;
    }
  }
}