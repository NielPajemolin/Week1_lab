import 'package:flutter/material.dart';
import 'components/info_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final String name = "Pajemolin, Niel Xavier D.";
  final String block = "BSIT 3.6";

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    const Color primaryBlue = Color(0xFF0A1F44);
    const Color lightBlue = Color(0xFFCFE8FF);

    return Scaffold(
      backgroundColor: lightBlue,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        elevation: 0,
        title: Text(
          "Profile",
          style: TextStyle(
            color: Colors.white,
            fontSize: screenWidth * 0.06,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          children: [
            CircleAvatar(
              radius: screenWidth * 0.18,
              backgroundColor: primaryBlue,
              child: Icon(
                Icons.person,
                color: Colors.white,
                size: screenWidth * 0.18,
              ),
            ),

            SizedBox(height: screenWidth * 0.08),

            // 🔹 Imported Widget
            InfoCard(
              name: name,
              block: block,
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
