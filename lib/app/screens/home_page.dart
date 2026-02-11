import 'package:bhushan_task/app/screens/update_habit_page.dart';
import 'package:bhushan_task/app/utils/app_theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/habit_bloc/habit_bloc.dart';
import '../bloc/habit_bloc/habit_event.dart';
import '../bloc/habit_bloc/habit_state.dart';
import '../models/habit_model.dart';
import '../utils/common_widgets/filter_dropdown.dart';
import '../utils/common_widgets/habit_card.dart';
import 'add_habit_page.dart';

class HomePage extends StatelessWidget {
  static const route = "/homePage";
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AddHabitPage.route);
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text("Home page", style: Theme.of(context).appBarTheme.titleTextStyle),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        actions: [IconButton(icon: const Icon(Icons.dark_mode), onPressed: AppTheme.toggle)],
      ),
      body: BlocBuilder<HabitBloc, HabitState>(
        builder: (context, state) {
          return state is HabitInitialState ? const Center(child: CircularProgressIndicator(color: Colors.red)) : _HomeTodoBodyWidget(state: state);
        },
      ),
    );
  }
}

class _HomeTodoBodyWidget extends StatelessWidget {
  const _HomeTodoBodyWidget({super.key, required this.state});
  final HabitState state;

  @override
  Widget build(BuildContext context) {
    final taskBlocState = state;
    final List<HabitEntry> taskList = taskBlocState.habitFilterType == FilterType.all ? taskBlocState.habitList : taskBlocState.habitFilteredList;

    if (taskBlocState is HabitEmptyState || taskBlocState.habitList.isEmpty) {
      return const Center(child: Text("You don't have any habit"));
    } else if (taskBlocState is HabitErrorState) {
      return const Center(child: Text("Something went wrong"));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        FilterDropDown(
          currentSelectedFilter: taskBlocState.habitFilterType,
          filterCallback: (filterType) {
            BlocProvider.of<HabitBloc>(context).add(HabitFilterEvent(currentFilterType: filterType, habitList: taskBlocState.habitList));
          },
        ),
        Expanded(
          child: ListView.builder(
            itemBuilder: (context, index) {
              final HabitEntry currentTask = taskList[index];
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, UpdateHabitPage.route, arguments: taskList[index]);
                },
                child: HabitCard(currentTask),
              );
            },
            itemCount: taskList.length,
          ),
        ),
      ],
    );
  }
}
