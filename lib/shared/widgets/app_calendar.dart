import 'package:flutter/material.dart';

class AppCalendar extends StatelessWidget {

  final DateTime selectedDate;

  final ValueChanged<DateTime>
  onDateSelected;

  const AppCalendar({

    super.key,

    required this.selectedDate,

    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {

    return CalendarDatePicker(

      initialDate: selectedDate,

      firstDate:
      DateTime(2020),

      lastDate:
      DateTime(2035),

      onDateChanged:
      onDateSelected,
    );
  }
}