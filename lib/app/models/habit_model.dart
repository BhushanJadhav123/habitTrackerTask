import '../utils/constants/app_strings.dart';
import '../utils/local_database/database_handler.dart';

class HabitEntry {
  final int id;
  final String title;
  final String discription;
  final String status;

  HabitEntry({required this.id, required this.title, required this.discription, required this.status});

  Map<String, Object?> toMap() {
    return {AppStrings.habitName: title, AppStrings.columnId: id, AppStrings.habitDisceription: discription, AppStrings.habitStatus: status};
  }

  /// Converting map into toHabitEntry
  static HabitEntry toHabitEntry(Map<String, dynamic> data) {
    return HabitEntry(
      id: data[AppStrings.columnId],
      title: data[AppStrings.habitName],
      discription: data[AppStrings.habitDisceription],
      status: data[AppStrings.habitStatus],
    );
  }
}

/// This extention convert string into Camlecasestring
extension CamleCaseString on String {
  String get toCapitalized => length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';
}
