import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/habit_model.dart';
import '../../utils/common_widgets/filter_dropdown.dart';
import '../../utils/constants/app_strings.dart';
import '../../utils/local_database/database_handler.dart';
import 'habit_event.dart';
import 'habit_state.dart';

class HabitBloc extends Bloc<HabitEvent, HabitState> {
  HabitBloc() : super(HabitInitialState()) {
    final databaseHandler = DataBaseHandler();

    /// Create event
    on<HabitCreateEvent>((event, emit) async {
      try {
        await databaseHandler.insert(event.habitEntry);

        // We are getting old task list from [TaskCreateEvent], and adding new TaskEntry
        // in this list for showing updated data on HomePage.
        List<HabitEntry> newTaskList = event.habitList;
        newTaskList.insert(0, event.habitEntry);
        final List<HabitEntry> filteredList = getFilteredList(event.habitList, event.currentFilterType);

        return emit(HabitCreatedState(habitList: newTaskList.toList(), habitFilteredList: filteredList, habitFilterType: event.currentFilterType));
      } catch (e) {
        debugPrint("ERROR $e");
        return emit(HabitErrorState(errorMessage: e.toString()));
      }
    });

    /// Fetch all locally stored Task.
    on<HabitFetchEvent>((event, emit) async {
      try {
        List<HabitEntry> habitEntries = [];

        final List data = await databaseHandler.getList();
        if (data.isEmpty) return emit(HabitEmptyState());
        for (Map dataMap in data) {
          habitEntries.add(
            HabitEntry(
              title: dataMap[AppStrings.habitName],
              discription: dataMap[AppStrings.habitDisceription],
              status: dataMap[AppStrings.habitStatus],
              id: dataMap[AppStrings.columnId],
            ),
          );
        }

        return emit(HabitLoadedState(habitList: habitEntries.reversed.toList(), habitFilterType: FilterType.all));
      } catch (e) {
        debugPrint("FetchERROR $e");
        return emit(HabitErrorState(errorMessage: e.toString()));
      }
    });

    // Delete task event
    on<HabitDeleteEvent>((event, emit) async {
      try {
        await databaseHandler.delete(event.habitEntry.id);
        List<HabitEntry> newTaskList = event.habitList;

        // Removing task from local variable for ui purpose.
        newTaskList.removeWhere((item) {
          return item.id == event.habitEntry.id;
        });
        final List<HabitEntry> filteredList = getFilteredList(event.habitList, event.currentFilterType);
        ;

        emit(
          HabitDeletedState(
            habitList: newTaskList,
            habitFilteredList: filteredList,
            // If we don't have any task then set task filter to all.
            habitFilterType: newTaskList.isEmpty ? FilterType.all : event.currentFilterType,
          ),
        );
      } catch (e) {
        debugPrint("DELETE ERROR $e");
        return emit(HabitErrorState(errorMessage: e.toString()));
      }
    });

    // Update task event
    on<HabitUpdateEvent>((event, emit) {
      try {
        databaseHandler.update(event.updatedHabit);

        // Get index of task which we are updating,
        final int index = event.habitList.indexWhere((element) => element.id == event.updatedHabit.id);

        // Remove old task from list of todos.
        event.habitList.removeAt(index);

        // Inserting updated task in todos list
        event.habitList.insert(index, event.updatedHabit);
        final List<HabitEntry> filteredList = getFilteredList(event.habitList, event.currentFilterType);
        emit(HabitUpdatedState(habitList: event.habitList, habitFilterType: event.currentFilterType, habitFilteredList: filteredList));
      } catch (e) {
        debugPrint("Update Error $e");
        return emit(HabitErrorState(errorMessage: e.toString()));
      }
    });

    // Filter task event
    on<HabitFilterEvent>((event, emit) {
      try {
        final List<HabitEntry> filteredList = getFilteredList(event.habitList, event.currentFilterType);
        emit(HabitFilteredState(habitFilterType: event.currentFilterType, habitList: event.habitList, habitFilteredList: filteredList));
      } catch (e) {
        debugPrint("Update Error $e");
      }
    });
  }

  List<HabitEntry> getFilteredList(List<HabitEntry> taskList, FilterType filterType) {
    return taskList.where((element) {
      return element.status == filterType.name.toCapitalized;
    }).toList();
  }
}
