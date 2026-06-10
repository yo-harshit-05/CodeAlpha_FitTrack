import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Notifications",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(15),

        children: [

          notificationTile(
            "🔥",
            "Daily Challenge",
            "Complete 20 Push-Ups today",
          ),

          notificationTile(
            "🏆",
            "Achievement",
            "Keep your streak alive!",
          ),

          notificationTile(
            "💧",
            "Water Reminder",
            "Drink more water today",
          ),

          notificationTile(
            "🥗",
            "Diet Reminder",
            "Stay on track with your meals",
          ),
        ],
      ),
    );
  }

  Widget notificationTile(
      String emoji,
      String title,
      String subtitle,
      ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: const Color(0xFF171717),
        borderRadius:
        BorderRadius.circular(18),
      ),

      child: Row(
        children: [

          Text(
            emoji,
            style:
            const TextStyle(fontSize: 28),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}