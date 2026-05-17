import 'package:flutter/material.dart';

class AppDataTable extends StatelessWidget {

  final List<String> headers;

  final List<List<String>> rows;

  const AppDataTable({

    super.key,

    required this.headers,

    required this.rows,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(22),
      ),

      child: SingleChildScrollView(

        scrollDirection: Axis.horizontal,

        child: DataTable(

          headingRowColor:
          WidgetStateProperty.all(
            Colors.grey.shade100,
          ),

          columns: headers.map((header) {

            return DataColumn(

              label: Text(

                header,

                style: const TextStyle(

                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            );

          }).toList(),

          rows: rows.map((row) {

            return DataRow(

              cells: row.map((cell) {

                return DataCell(
                  Text(cell),
                );

              }).toList(),
            );

          }).toList(),
        ),
      ),
    );
  }
}