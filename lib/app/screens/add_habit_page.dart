import 'package:bhushan_task/app/models/habit_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/habit_bloc/habit_bloc.dart';
import '../bloc/habit_bloc/habit_event.dart';
import '../utils/common_widgets/alert_dialog.dart';
import '../utils/common_widgets/app_bar_leading.dart';
import '../utils/common_widgets/custom_buttons.dart';
import '../utils/common_widgets/custom_field.dart';
import '../utils/common_widgets/select_due_date.dart';
import '../utils/common_widgets/task_status.dart';

// ignore: must_be_immutable
class AddHabitPage extends StatelessWidget {
  static const route = 'addHabitPage/';
  AddHabitPage({super.key});

  String todoTitle = "";
  String description = "";
  String dueDate = "";
  String taskStatus = HabitStatus.values[1].name.toCapitalized; // Setting task status as pending.
  @override
  Widget build(BuildContext context) {
    final habitBlocState = BlocProvider.of<HabitBloc>(context).state;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: const AppBarLeadingIcon(),
        title: Text("Add Habit", style: Theme.of(context).appBarTheme.titleTextStyle),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SingleChildScrollView(
          child: Container(
            width: double.maxFinite,
            margin: const EdgeInsets.only(top: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Add New Habit", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)),
                const SizedBox(height: 14),

                // Title field
                CustomTextfield(
                  maxLines: 1,
                  text: "Enter habit name",
                  onCallBack: (title) {
                    todoTitle = title;
                  },
                ),
                const SizedBox(height: 20),

                // Discription field
                CustomTextfield(
                  text: "Enter Discription",
                  maxLines: 3,
                  onCallBack: (value) {
                    description = value;
                  },
                ),

                // const SizedBox(height: 15),
                // const Padding(
                //   padding: EdgeInsets.only(left: 20.0),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.start,
                //     children: [Text("Due date:", style: TextStyle(fontSize: 18))],
                //   ),
                // ),

                // const SizedBox(height: 10),

                // // Due date field
                // SelectDueDate(
                //   slectedDateCallBack: (value) {
                //     dueDate = value;
                //   },
                // ),
                const SizedBox(height: 20),

                // Status field
                const Padding(
                  padding: EdgeInsets.only(left: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [Text("Select Status:", style: TextStyle(fontSize: 18))],
                  ),
                ),
                const SizedBox(height: 10),
                HabitStatusStatusDropDownWidget(
                  selectedStatus: taskStatus,
                  onStatusCallBack: (HabitStatus? status) {
                    taskStatus = HabitStatus.values[status!.index].name.toCapitalized;
                  },
                ),
                const SizedBox(height: 30),
                // Save button
                CustomButtonWidget(
                  onPress: () {
                    if (description == "" || todoTitle == "") {
                      return showAlertDialog(context);
                    }
                    // Creating new task.
                    BlocProvider.of<HabitBloc>(context).add(
                      HabitCreateEvent(
                        currentFilterType: habitBlocState.habitFilterType,
                        HabitEntry(title: todoTitle, discription: description, id: DateTime.timestamp().microsecondsSinceEpoch, status: taskStatus),
                        habitList: habitBlocState.habitList.isEmpty ? [] : habitBlocState.habitList,
                      ),
                    );

                    Navigator.pop(context);
                  },
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
