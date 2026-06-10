class WorkoutLog {
  final String exerciseName;
  final String category;
  final String trackingType;
  final int value;
  final double calories;
  final DateTime timestamp;

  WorkoutLog({
    required this.exerciseName,
    required this.category,
    required this.trackingType,
    required this.value,
    required this.calories,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'exerciseName': exerciseName,
      'category': category,
      'trackingType': trackingType,
      'value': value,
      'calories': calories,
      'timestamp': timestamp,
    };
  }
}