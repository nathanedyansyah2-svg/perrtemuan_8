import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pertemuan_8/fcm_token_card.dart';
import 'package:pertemuan_8/notification_service.dart';

class UserInfoScreen extends StatefulWidget {
  final User user;
  const UserInfoScreen({Key? key, required this.user}) : super(key: key);

   @override
  State<UserInfoScreen> createState() => _UserInfoScreenState();
}

class _UserInfoScreenState extends State<UserInfoScreen> {
  String statusTopic = 'Statusnya belum dipilih';
  bool sedangMemproses = false;

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
  }
  
  /// fungsi subscribe
  Future<void> _subscribeKelas() async {
    setState(() {
      sedangMemproses = true;
    });

    final berhasil = await NotificationService.subscribeKelas();

    if(!mounted) return;

    setState(() {
      sedangMemproses = false;

      if (berhasil) {
        statusTopic = 'Sudah Subscribe';
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(
        berhasil
        ? 'Berhasil Subscribe topic kelas'
        : 'Gagal Subscribe topic kelas!',
      ),
      ),
    );
  }

  ///fungsi unsubscribe
   Future<void> _unsubscribeKelas() async {
    setState(() {
      sedangMemproses = true;
    });

    final berhasil = await NotificationService.unsubscribeKelas();

    if (!mounted) return;

    setState(() {
      sedangMemproses = false;

      if (berhasil) {
        statusTopic = 'Sudah Unsubscribe';
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          berhasil
          ? 'Berhasil Unsubscribe topic kelas!'
          : 'Gagal Unsubscribe topic kelas!',
        ),
        ),
      );
   }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard User'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 100,
                backgroundImage: AssetImage('assets/images/freya.jpg'),
              ),
              const SizedBox(height: 24),
              const Text(
                'Login Berhasil!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'UID: ${widget.user.uid}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text('Email: ${widget.user.email ?? "Tidak ada email"}'),
                      const SizedBox(height: 8),
                      Text(
                        'Email Terverifikasi: ${widget.user.emailVerified ? "Ya" : "Tidak"}',
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Terakhir Login: ${widget.user.metadata.lastSignInTime.toString()}',
                      ),
                    ],
                  ),
                ),
              ),
               const SizedBox(height: 16),     // <-- BARU
              const FcmTokenCard(),
              const SizedBox(height: 24),
              /// card judul topic fcm
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        'Pengaturan Topic FCM',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        statusTopic,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: statusTopic == 'Sudah Subscribe'
                          ? Colors.green
                          :statusTopic == 'Sudah Unsubscribe'
                          ? Colors.red
                          :Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: sedangMemproses
                          ? null
                          : _subscribeKelas,
                          icon: const Icon(Icons.notifications_active),
                          label: const Text('Subscribe Topic Kelas'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                          ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: sedangMemproses 
                          ? null
                          : _unsubscribeKelas,
                          icon: const Icon(Icons.notifications_off),
                          label: const Text('Unsubscribe Topic Kelas'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                      if (sedangMemproses) ...[
                        const SizedBox(height: 16),
                        const CircularProgressIndicator(),
                      ],
                    ],
                  ), 
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
