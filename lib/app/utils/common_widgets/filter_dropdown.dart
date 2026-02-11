import 'package:bhushan_task/app/models/habit_model.dart';
import 'package:flutter/material.dart';

enum FilterType { completed, pending, all }

class FilterDropDown extends StatefulWidget {
 const FilterDropDown(
      {super.key,
      required this.filterCallback,
      required this.currentSelectedFilter});
  final FilterType currentSelectedFilter;
  final Function(FilterType) filterCallback;
  @override
  State<FilterDropDown> createState() => _FilterDropDownState();
}

class _FilterDropDownState extends State<FilterDropDown> {
  String dropdownValue = 'All';
  @override
  void initState() {
    super.initState();

    if (widget.currentSelectedFilter == FilterType.completed) {
      dropdownValue = FilterType.completed.name.toCapitalized;
    } else if (widget.currentSelectedFilter == FilterType.pending) {
      dropdownValue = FilterType.pending.name.toCapitalized;
    } else {
      dropdownValue = FilterType.all.name.toCapitalized;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.green),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: DropdownButton<String>(
        icon: const Icon(Icons.keyboard_arrow_down_rounded),
        // style: const TextStyle(fontSize: 18, color: Colors.black),
        isDense: true,
        iconSize: 26,
        padding: const EdgeInsets.only(left: 10),
        iconDisabledColor: Colors.blue,
        value: dropdownValue,
        onChanged: (String? newValue) {
          setState(() {
            dropdownValue = newValue!;

            /// Filtering filter type according to dropdown value.
            final selectedFilterType = FilterType.values
                .where((element) => element.name.toCapitalized == dropdownValue)
                .toList()
                .first;

            widget.filterCallback(selectedFilterType);
          });
        },
        items: <String>['All', 'Completed', 'Pending']
            .map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(
              value,
            ),
          );
        }).toList(),
      ),
    );
  }
}
