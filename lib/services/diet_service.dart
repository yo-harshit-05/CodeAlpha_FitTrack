class DietService {

  static Map<String, dynamic>
  generateDietPlan({

    required double weight,
    required double height,
  }) {

    final bmi =
        weight /
            ((height / 100) *
                (height / 100));

    int calories;

    if (bmi < 18.5) {
      calories = 2800;
    } else if (bmi < 25) {
      calories = 2200;
    } else {
      calories = 1800;
    }

    return {

      "calories": calories,

      "protein":
      (weight * 1.8).round(),

      "carbs":
      (calories * 0.5 / 4)
          .round(),

      "fats":
      (calories * 0.25 / 9)
          .round(),
    };
  }
}