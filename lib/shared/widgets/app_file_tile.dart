import 'package:flutter/material.dart';

class AppFileTile
    extends StatelessWidget {

  final String fileName;

  final String size;

  final IconData icon;

  const AppFileTile({

    super.key,

    required this.fileName,

    required this.size,

    this.icon = Icons.insert_drive_file,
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

          Container(

            padding:
            const EdgeInsets.all(12),

            decoration: BoxDecoration(

              color:
              Colors.deepPurple
                  .withOpacity(0.12),

              borderRadius:
              BorderRadius.circular(
                14,
              ),
            ),

            child: Icon(
              icon,
              color: Colors.deepPurple,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  fileName,

                  style: const TextStyle(

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(

                  size,

                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          IconButton(

            onPressed: () {},

            icon: const Icon(
              Icons.download,
            ),
          ),
        ],
      ),
    );
  }
}