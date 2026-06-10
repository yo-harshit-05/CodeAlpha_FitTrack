import '../models/exercise_model.dart';

final List<ExerciseModel> allExercises = [

  // STRENGTH

  ExerciseModel(
    name: "Push Ups",
    category: "Strength",
    image: "assets/images/pushups.png",
    trackingType: "reps",
    secondsPerRep: 3,
  ),

  ExerciseModel(
    name: "Squats",
    category: "Strength",
    image: "assets/images/squats.png",
    trackingType: "reps",
    secondsPerRep: 4,
  ),

  ExerciseModel(
    name: "Pull Ups",
    category: "Strength",
    image: "assets/images/pullups.png",
    trackingType: "reps",
    secondsPerRep: 5,
  ),

  ExerciseModel(
    name: "Lunges",
    category: "Strength",
    image: "assets/images/lunges.png",
    trackingType: "reps",
    secondsPerRep: 4,
  ),

  // CARDIO

  ExerciseModel(
    name: "Running",
    category: "Cardio",
    image: "assets/images/running.png",
    trackingType: "duration",
  ),

  ExerciseModel(
    name: "Jumping Jacks",
    category: "Cardio",
    image: "assets/images/jumpingjacks.png",
    trackingType: "duration",
  ),

  ExerciseModel(
    name: "Burpees",
    category: "Cardio",
    image: "assets/images/burpees.png",
    trackingType: "duration",
  ),

  ExerciseModel(
    name: "Cycling",
    category: "Cardio",
    image: "assets/images/cycling.png",
    trackingType: "duration",
  ),

  // YOGA

  ExerciseModel(
    name: "Tree Pose",
    category: "Yoga",
    image: "assets/images/treepose.png",
    trackingType: "duration",
  ),

  ExerciseModel(
    name: "Sun Salutation",
    category: "Yoga",
    image: "assets/images/sunsalutation.png",
    trackingType: "duration",
  ),

  ExerciseModel(
    name: "Cobra Pose",
    category: "Yoga",
    image: "assets/images/cobrapose.png",
    trackingType: "duration",
  ),

  ExerciseModel(
    name: "Lotus Pose",
    category: "Yoga",
    image: "assets/images/lotus.png",
    trackingType: "duration",
  ),

  // CORE

  ExerciseModel(
    name: "Plank",
    category: "Core",
    image: "assets/images/plank.png",
    trackingType: "duration",
  ),

  ExerciseModel(
    name: "Mountain Climbers",
    category: "Core",
    image: "assets/images/mountain.png",
    trackingType: "duration",
  ),

  ExerciseModel(
    name: "Russian Twist",
    category: "Core",
    image: "assets/images/russian.png",
    trackingType: "reps",
    secondsPerRep: 2,
  ),

  ExerciseModel(
    name: "Leg Raises",
    category: "Core",
    image: "assets/images/leg.png",
    trackingType: "reps",
    secondsPerRep: 3,
  ),
];