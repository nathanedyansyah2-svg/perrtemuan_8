import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pertemuan_8/screens/Login_screen.dart';
import 'package:pertemuan_8/screens/user_info_screen.dart';


class AuthWrapper extends StatelessWidget {
  const AuthWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
         if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
         }
         if (snapshot.hasData) {
          return UserInfoScreen(user: snapshot.data!);
         }
         return const LoginScreen();
      },  
    );
    
  }
}