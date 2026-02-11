import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/habit_bloc/habit_bloc.dart';
import '../bloc/habit_bloc/habit_event.dart';
import '../bloc/habit_bloc/habit_state.dart';
import '../models/habit_model.dart';
import '../utils/common_widgets/alert_dialog.dart';
import '../utils/common_widgets/app_bar_leading.dart';
import '../utils/common_widgets/custom_buttons.dart';
import '../utils/common_widgets/custom_field.dart';
import '../utils/common_widgets/select_due_date.dart';
import '../utils/common_widgets/task_status.dart';
import '../utils/constants/app_strings.dart';
import '../utils/local_database/database_handler.dart';

class UpdateHabitPage extends StatelessWidget {
  static const route = "/updatePageTask";
  const UpdateHabitPage({super.key, required this.habitEntry});
  final HabitEntry habitEntry;

  @override
  Widget build(BuildContext context) {
    final taskBloc = BlocProvider.of<HabitBloc>(context);
    final List<HabitEntry> habitEntryList = taskBloc.state.habitList;

    Map<String, dynamic> dataMap = habitEntry.toMap();

    return Builder(
      builder: (context) {
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            leading: const AppBarLeadingIcon(),
            title: const Text(
              "Update Habit",
              style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.w600),
            ),
            backgroundColor: Colors.blue,
          ),
          body: BlocListener<HabitBloc, HabitState>(
            listener: (context, state) {
              if (state is HabitUpdatedState) {
                Navigator.of(context).pop();
              }
            },
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: SingleChildScrollView(
                child: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),

                      // Title field
                      CustomTextfield(
                        text: "Enter title",
                        intitalText: habitEntry.title,
                        onCallBack: (title) {
                          dataMap[AppStrings.habitName] = title;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Discription field
                      CustomTextfield(
                        text: "Enter Discription",
                        intitalText: habitEntry.discription,
                        maxLines: 3,
                        onCallBack: (discription) {
                          dataMap[AppStrings.habitDisceription] = discription;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Status field
                      const Padding(
                        padding: EdgeInsets.only(left: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [Text("Select status:", style: TextStyle(fontSize: 18))],
                        ),
                      ),
                      const SizedBox(height: 10),
                      HabitStatusStatusDropDownWidget(
                        selectedStatus: dataMap[AppStrings.habitStatus],
                        onStatusCallBack: (HabitStatus? status) {
                          final selectedStatus = HabitStatus.values[status!.index].name;
                          dataMap[AppStrings.habitStatus] = selectedStatus.replaceFirst(selectedStatus[0], selectedStatus[0].toUpperCase());
                        },
                      ),

                      const SizedBox(height: 40),

                      // Update button
                      CustomButtonWidget(
                        buttonText: "Update",
                        onPress: () async {
                          FocusScope.of(context).unfocus();
                          if (dataMap[AppStrings.habitName] == "" || dataMap[AppStrings.habitStatus] == "") {
                            showAlertDialog(context);
                            return;
                          }
                          BlocProvider.of<HabitBloc>(context).add(
                            HabitUpdateEvent(
                              updatedHabit: HabitEntry.toHabitEntry(dataMap),
                              currentFilterType: taskBloc.state.habitFilterType,
                              habitList: habitEntryList,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
