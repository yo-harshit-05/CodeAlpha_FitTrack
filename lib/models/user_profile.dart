class UserProfile {
  final String name;
  final int age;
  final double weight;
  final double height;
  final String gender;
  final String fitnessLevel;
  final String fitnessGoal;
  final String photoUrl;

  UserProfile({
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
    required this.fitnessLevel,
    required this.fitnessGoal,
    required this.photoUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'weight': weight,
      'height': height,
      'gender': gender,
      'fitnessLevel': fitnessLevel,
      'fitnessGoal': fitnessGoal,
      'photoUrl': photoUrl,
    };
  }
}