import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SelectDueDate extends StatefulWidget {
  const SelectDueDate(
      {super.key, required this.slectedDateCallBack, this.taskDate});
  final Function(String) slectedDateCallBack;
  final String? taskDate;

  @override
  State<SelectDueDate> createState() => _SelectDueDateState();
}

class _SelectDueDateState extends State<SelectDueDate> {
  final formatter = DateFormat('dd/MM/yyyy');
  late DateTime selectedDate;
  @override
  void initState() {
    final formateTodayDateToString = formatter.format(DateTime.now());
    selectedDate = formatter.parse(widget.taskDate ?? formateTodayDateToString);
    widget.slectedDateCallBack(formatter.format(selectedDate));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final selectedFormatedDate = formatter.format(selectedDate);
    return InkWell(
      onTap: () async {
        /// Allowing user to select today date or future dates.
        final DateTime? userSelectedDate = await showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: DateTime.now(),
          lastDate: DateTime(2026),
        );
        if (userSelectedDate != null) {
          setState(() {
            selectedDate = userSelectedDate;
            widget.slectedDateCallBack(formatter.format(selectedDate));
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.blue,
        ),
        alignment: Alignment.bottomLeft,
        child: Text(selectedFormatedDate,
            style: const TextStyle(color: Colors.black, fontSize: 18)),
      ),
    );
  }
}
