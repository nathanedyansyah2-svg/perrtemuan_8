import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pertemuan_8/screens/dashboard_screen.dart';
import 'package:pertemuan_8/screens/login_screen.dart'; // sesuaikan path halaman login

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
          // [Materi 9] Dashboard baru yang terhubung ke backend API
          return DashboardScreen(
            key: ValueKey(snapshot.data!.uid), // ganti akun → layar baru
            user: snapshot.data!,
          );
        }

        // Jika belum login, arahkan ke halaman Login
        return const LoginScreen();
      }, // <-- Penutup builder
    ); // <-- Penutup StreamBuilder
  } // <-- Penutup method build
} // <-- Penutup class AuthWrapper