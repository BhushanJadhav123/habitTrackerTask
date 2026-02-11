import 'package:bhushan_task/app/models/habit_model.dart';
import 'package:bhushan_task/app/utils/common_widgets/task_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/habit_bloc/habit_bloc.dart';
import '../../bloc/habit_bloc/habit_event.dart';
import 'custom_buttons.dart';
import 'filter_dropdown.dart';

class HabitCard extends StatelessWidget {
  final HabitEntry habitEntry;
  final bool usedForSearching;
  const HabitCard(this.habitEntry, {super.key, this.usedForSearching = false});

  @override
  Widget build(BuildContext context) {
    final bool isTaskPending = habitEntry.status == HabitStatus.values[1].name.toCapitalized;
    final habitBloc = BlocProvider.of<HabitBloc>(context);
    final FilterType filterType = habitBloc.state.habitFilterType;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      margin: const EdgeInsets.all(12),
      color: isDarkMode ? Colors.grey.withValues(alpha: 0.2) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.only(left: 12.0, bottom: 6, top: 10, right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Task title
            Text(
              habitEntry.title,
              overflow: TextOverflow.clip,
              maxLines: 2,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            const SizedBox(height: 4),

            // Task discription
            Text(habitEntry.discription, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Status of Task
                Chip(
                  backgroundColor: isTaskPending ? Colors.redAccent : Colors.green,
                  labelPadding: const EdgeInsets.symmetric(horizontal: 10),
                  padding: const EdgeInsets.all(0),
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
                  side: BorderSide.none,
                  label: Text("Status: ${habitEntry.status}", style: const TextStyle(fontSize: 14,color: Colors.white)),
                ),

                // Delete button
                DeleteButtonWidget(
                  deleteOnPress: () {
                    habitBloc.add(HabitDeleteEvent(habitEntry, currentFilterType: filterType, habitList: habitBloc.state.habitList));
                  },
                ),
              ],
            ),
            // // Task due date
            // Chip(
            //   backgroundColor: Colors.black.withOpacity(0.25),
            //   labelPadding: const EdgeInsets.symmetric(horizontal: 10),
            //   padding: const EdgeInsets.all(0),
            //   shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
            //   side: BorderSide.none,
            //   label: Text("Date: ${habitEntry.dueDate}", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            // ),
          ],
        ),
      ),
    );
  }
}
