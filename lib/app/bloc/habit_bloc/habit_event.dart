import '../../models/habit_model.dart';
import '../../utils/common_widgets/filter_dropdown.dart';

abstract class HabitEvent {
  final List<HabitEntry> habitList;
  final FilterType currentFilterType;
  HabitEvent(
      {this.habitList = const [], this.currentFilterType = FilterType.all});
}

class HabitCreateEvent extends HabitEvent {
  final HabitEntry habitEntry;
  HabitCreateEvent(
    this.habitEntry, {
    required super.habitList,
    required super.currentFilterType,
  });
}

class HabitUpdateEvent extends HabitEvent {
  final HabitEntry updatedHabit;
  HabitUpdateEvent(
      {required super.habitList,
      required this.updatedHabit,
      required super.currentFilterType});
}

class HabitDeleteEvent extends HabitEvent {
  final HabitEntry habitEntry;
  HabitDeleteEvent(this.habitEntry,
      {super.habitList, required super.currentFilterType});
}

class HabitFetchEvent extends HabitEvent {}

class HabitFilterEvent extends HabitEvent {
  HabitFilterEvent({required super.habitList, required super.currentFilterType});
}
