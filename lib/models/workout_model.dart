class WorkoutModel {
  final String workoutName;
  final int duration;
  final int calories;

  WorkoutModel({
    required this.workoutName,
    required this.duration,
    required this.calories,
  });

  Map<String, dynamic> toMap() {
    return {
      'workoutName': workoutName,
      'duration': duration,
      'calories': calories,
    };
  }

  factory WorkoutModel.fromMap(Map<String, dynamic> map) {
    return WorkoutModel(
      workoutName: map['workoutName'] ?? '',
      duration: map['duration'] ?? 0,
      calories: map['calories'] ?? 0,
    );
  }
}