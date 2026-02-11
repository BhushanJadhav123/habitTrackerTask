
import '../../models/habit_model.dart';
import '../../utils/common_widgets/filter_dropdown.dart';

abstract class HabitState {
  final List<HabitEntry> habitList;
  final List<HabitEntry> habitFilteredList;
  final FilterType habitFilterType;
  HabitState({this.habitList = const [], this.habitFilterType = FilterType.all, this.habitFilteredList = const []});
}

class HabitInitialState extends HabitState {}

class HabitLoadedState extends HabitState {
  HabitLoadedState({required super.habitList, required super.habitFilterType});
}

class HabitEmptyState extends HabitState {}

class HabitCreatedState extends HabitState {
  HabitCreatedState({required super.habitList, required super.habitFilterType, required super.habitFilteredList});
}

class HabitDeletedState extends HabitState {
  HabitDeletedState({required super.habitList, required super.habitFilterType, required super.habitFilteredList});
}

class HabitUpdatedState extends HabitState {
  HabitUpdatedState({required super.habitList, required super.habitFilterType, required super.habitFilteredList});
}

class HabitFilteredState extends HabitState {
  HabitFilteredState({required super.habitList, required super.habitFilterType, required super.habitFilteredList});
}

class HabitErrorState extends HabitState {
  HabitErrorState({required final String errorMessage});
}
