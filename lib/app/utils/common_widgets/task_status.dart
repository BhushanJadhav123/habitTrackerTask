import 'package:bhushan_task/app/models/habit_model.dart';
import 'package:flutter/material.dart';

enum HabitStatus { completed, pending }

class HabitStatusStatusDropDownWidget extends StatefulWidget {
  const HabitStatusStatusDropDownWidget({super.key, required this.onStatusCallBack, this.selectedStatus});

  final Function(HabitStatus?) onStatusCallBack;
  final String? selectedStatus;

  @override
  State<HabitStatusStatusDropDownWidget> createState() => _HabitStatusStatusDropDownWidgetState();
}

class _HabitStatusStatusDropDownWidgetState extends State<HabitStatusStatusDropDownWidget> {
  late String selectedValue;

  final List<String> itemList = ['Completed', "Pending"];

  @override
  void initState() {
    selectedValue = widget.selectedStatus == null ? itemList[0] : widget.selectedStatus.toString();

    /// Setting callback for initial selected value.
    HabitStatus.completed.name.toCapitalized == selectedValue
        ? widget.onStatusCallBack(HabitStatus.completed)
        : widget.onStatusCallBack(HabitStatus.pending);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isDarkMode ? Colors.white : Colors.black),
      ),
      child: DropdownButton<String>(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        style: const TextStyle(fontSize: 20, color: Colors.black),
        underline: Container(),
        focusColor: Theme.of(context).scaffoldBackgroundColor,
        alignment: Alignment.centerRight,
        dropdownColor: isDarkMode ? Colors.black : Colors.white,
        isExpanded: true,
        elevation: 10,
        value: selectedValue,
        items: itemList.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black)),
          );
        }).toList(),
        onChanged: (newStatus) {
          setState(() {
            selectedValue = newStatus ?? HabitStatus.pending.name.toCapitalized;
            // Setting callback according to status of task.
            (newStatus == HabitStatus.completed.name.toCapitalized)
                ? widget.onStatusCallBack(HabitStatus.completed)
                : widget.onStatusCallBack(HabitStatus.pending);
          });
        },
      ),
    );
  }
}
