import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/auth_service.dart';
import '../services/sharedpref_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthService _auth = AuthService();
  final SharedPrefService _pref = SharedPrefService();

  final User? user = FirebaseAuth.instance.currentUser;

  void logout() async {
    await _auth.logout();
    await _pref.clear();

    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("No user logged in")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        automaticallyImplyLeading: false,
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user!.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data?.data() as Map<String, dynamic>?;

          final String name = data?['name'] ?? 'No Name';
          final String instagram = data?['instagram'] ?? '-';
          final String photoUrl = data?['photoUrl'] ?? '';

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // 👤 FOTO PROFILE
                CircleAvatar(
                  radius: 50,
                  backgroundImage:
                      photoUrl.isNotEmpty ? NetworkImage(photoUrl) : null,
                  child: photoUrl.isEmpty
                      ? const Icon(Icons.person, size: 50)
                      : null,
                ),

                const SizedBox(height: 20),

                // 🧑 NAMA (FIXED)
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                // 📧 EMAIL
                Text(user!.email ?? ""),

                const SizedBox(height: 10),

                // 📸 INSTAGRAM
                Text("Instagram: $instagram"),

                const SizedBox(height: 30),

                // 🚪 LOGOUT BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    onPressed: logout,
                    child: const Text("Log Out"),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
