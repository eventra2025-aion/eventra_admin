import 'package:flutter/material.dart';

class AppTable extends StatelessWidget {

  final List<DataColumn> columns;

  final List<DataRow> rows;

  const AppTable({

    super.key,

    required this.columns,

    required this.rows,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: SingleChildScrollView(

        scrollDirection: Axis.horizontal,

        child: DataTable(

          headingRowHeight: 60,

          dataRowMinHeight: 64,

          dataRowMaxHeight: 70,

          horizontalMargin: 20,

          columnSpacing: 40,

          columns: columns,

          rows: rows,
        ),
      ),
    );
  }
}