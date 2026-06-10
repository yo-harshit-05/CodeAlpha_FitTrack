class ExerciseModel {
  final String name;
  final String category;
  final String image;
  final String trackingType;
  final int secondsPerRep;

  const ExerciseModel({
    required this.name,
    required this.category,
    required this.image,
    required this.trackingType,
    this.secondsPerRep = 0,
  });
}