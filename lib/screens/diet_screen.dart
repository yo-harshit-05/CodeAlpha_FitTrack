import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../data/diet_data.dart';
import '../services/diet_service.dart';

class DietScreen extends StatefulWidget {
  const DietScreen({super.key});

  @override
  State<DietScreen> createState() =>
      _DietScreenState();
}

class _DietScreenState
    extends State<DietScreen> {
  Future<Map<String, dynamic>>
  getDietPlan() async {

    final user =
    await firestoreService
        .getUserProfile();

    return DietService
        .generateDietPlan(
      weight:
      (user['weight'] ?? 70)
          .toDouble(),
      height:
      (user['height'] ?? 170)
          .toDouble(),
    );
  }
  final FirestoreService firestoreService =
  FirestoreService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFF0D0D0D),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // HEADER

              Container(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  15,
                  20,
                  20,
                ),

                child: Row(
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Row(
                            children: [

                              Image.asset(
                                "assets/images/logo.png",
                                height: 36,
                              ),

                              const SizedBox(width: 10),

                              RichText(
                                text: const TextSpan(
                                  children: [

                                    TextSpan(
                                      text: "Diet ",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 34,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    TextSpan(
                                      text: "Planner",
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 34,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),

                          const Text(
                            "Eat smart, stay fit 🍎",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      height: 50,
                      width: 50,

                      decoration: BoxDecoration(
                        color: const Color(0xFF171717),
                        borderRadius:
                        BorderRadius.circular(15),
                      ),

                      child: const Icon(
                        Icons.restaurant_menu,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),

              // DAILY GOAL CARD

              FutureBuilder(
                future: getDietPlan(),

                builder: (context, snapshot) {

                  if (!snapshot.hasData) {
                    return const SizedBox();
                  }

                  final plan =
                  snapshot.data!;

                  return DailyGoalCard(
                    calories:
                    plan['calories'],
                    protein:
                    plan['protein'],
                    carbs:
                    plan['carbs'],
                    fats:
                    plan['fats'],
                  );
                },
              ),
              const SizedBox(height: 0),

              // WATER TRACKER

              StreamBuilder(
                stream: firestoreService
                    .getDietData(),

                builder:
                    (context, snapshot) {

                  int water = 0;

                  if (snapshot.hasData &&
                      snapshot.data!
                          .exists) {

                    final data =
                    snapshot.data!
                        .data()
                    as Map<
                        String,
                        dynamic>;

                    water =
                        data['waterIntake']
                            ??
                            0;
                  }

                  return Container(
                    margin:
                    const EdgeInsets
                        .all(16),

                    padding:
                    const EdgeInsets
                        .all(20),

                    decoration:
                    BoxDecoration(
                      color:
                      const Color(
                          0xFF171717),
                      borderRadius:
                      BorderRadius
                          .circular(
                          20),
                    ),

                    child: Column(
                      children: [

                        const Text(
                          "Water Intake",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 15),

                        Text(
                          "$water / 8 Glasses",
                          style:
                          const TextStyle(
                            color:
                            Colors.blue,
                            fontSize: 22,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 15),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                          children:
                          List.generate(
                            8,
                                (index) =>
                                Padding(
                                  padding:
                                  const EdgeInsets
                                      .symmetric(
                                      horizontal:
                                      4),
                                  child: Icon(
                                    Icons
                                        .local_drink,
                                    color: index <
                                        water
                                        ? Colors
                                        .blue
                                        : Colors
                                        .grey,
                                  ),
                                ),
                          ),
                        ),

                        const SizedBox(
                            height: 15),

                        ElevatedButton(
                          onPressed: () {
                            firestoreService
                                .increaseWaterIntake();
                          },

                          style:
                          ElevatedButton
                              .styleFrom(
                            backgroundColor:
                            Colors.blue,
                          ),

                          child: const Icon(
                            Icons.add,
                            color:
                            Colors.white,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),

              mealCard(
                icon: Icons.wb_sunny,
                iconColor: Colors.orange,
                title: "Breakfast",
                target: "550 kcal",

                foods: [
                  "🥣 Oats",
                  "🥛 Milk",
                  "🍌 Banana",
                  "🥜 Peanut Butter",
                  "🌰 Almonds",
                ],

                protein: "28g",
                carbs: "75g",
                fats: "15g",
              ),

              mealCard(
                icon: Icons.sunny,
                iconColor: Colors.red,

                title: "Lunch",
                target: "750 kcal",

                foods: [
                  "🍚 Rice",
                  "🥣 Dal",
                  "🧀 Paneer",
                  "🥗 Salad",
                  "🥛 Curd",
                ],

                protein: "35g",
                carbs: "95g",
                fats: "20g",
              ),

              mealCard(
                icon: Icons.nightlight,
                iconColor: Colors.purple,

                title: "Dinner",
                target: "700 kcal",

                foods: [
                  "🫓 Chapati",
                  "🍗 Chicken",
                  "🥗 Vegetables",
                  "🥣 Yogurt",
                ],

                protein: "30g",
                carbs: "65g",
                fats: "18g",
              ),

              mealCard(
                icon: Icons.coffee,
                iconColor: Colors.green,

                title: "Snacks",
                target: "200 kcal",

                foods: [
                  "🍎 Apple",
                  "🥤 Protein Shake",
                  "🫛 Roasted Chana",
                  "🌰 Walnuts",
                ],

                protein: "10g",
                carbs: "25g",
                fats: "8g",
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget mealCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String target,
    required List<String> foods,
    required String protein,
    required String carbs,
    required String fats,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius:
        BorderRadius.circular(24),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              CircleAvatar(
                backgroundColor:
                iconColor.withOpacity(0.2),

                child: Icon(
                  icon,
                  color: iconColor,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),

              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: Colors.red
                      .withOpacity(0.15),

                  borderRadius:
                  BorderRadius.circular(
                      20),
                ),

                child: Text(
                  target,
                  style: const TextStyle(
                    color: Colors.red,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Wrap(
            spacing: 8,
            runSpacing: 8,

            children: foods.map((food) {
              return Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),

                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius:
                  BorderRadius.circular(
                      15),
                ),

                child: Text(
                  food,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment:
            MainAxisAlignment
                .spaceAround,

            children: [

              macroItem(
                protein,
                "Protein",
                Colors.green,
              ),

              macroItem(
                carbs,
                "Carbs",
                Colors.blue,
              ),

              macroItem(
                fats,
                "Fats",
                Colors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget macroItem(
      String value,
      String title,
      Color color,
      ) {
    return Column(
      children: [

        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 22,
            fontWeight:
            FontWeight.bold,
          ),
        ),

        Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
  Widget DailyGoalCard({
    required int calories,
    required int protein,
    required int carbs,
    required int fats,
  }) {

    return Container(
      width: double.infinity,
      margin:
      const EdgeInsets.all(16),

      padding:
      const EdgeInsets.all(20),

      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(25),

        gradient:
        const LinearGradient(
          colors: [
            Color(0xFF3A0000),
            Colors.black,
          ],
        ),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          const Text(
            "Daily Goal",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            "$calories kcal",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "$protein g Protein",
            style: const TextStyle(
              color: Colors.green,
            ),
          ),

          Text(
            "$carbs g Carbs",
            style: const TextStyle(
              color: Colors.blue,
            ),
          ),

          Text(
            "$fats g Fats",
            style: const TextStyle(
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}