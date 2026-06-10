import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../navigation/main_navigation_screen.dart';
import 'complete_profile_screen.dart';
import 'login_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {

        if (authSnapshot.connectionState ==
            ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (!authSnapshot.hasData) {
          return const LoginScreen();
        }

        final uid = authSnapshot.data!.uid;

        return FutureBuilder<DocumentSnapshot>(
          future: FirebaseFirestore.instance
              .collection('users')
              .doc(uid)
              .get(),

          builder: (context, profileSnapshot) {

            if (profileSnapshot.connectionState ==
                ConnectionState.waiting) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

            print("PROFILE EXISTS: ${profileSnapshot.data?.exists}");
            print("PROFILE ERROR: ${profileSnapshot.error}");

            if (profileSnapshot.hasError) {
              return Scaffold(
                body: Center(
                  child: Text(
                    profileSnapshot.error.toString(),
                  ),
                ),
              );
            }

            if (!profileSnapshot.hasData ||
                !profileSnapshot.data!.exists) {

              print("PROFILE NOT FOUND");

              return const CompleteProfileScreen();
            }

            print("PROFILE FOUND");

            return const MainNavigationScreen();

            return const MainNavigationScreen();
          },
        );
      },
    );
  }
}