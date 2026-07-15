import 'package:flutter/material.dart';

void main() => runApp(const ProfileApp());

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF111111),
        cardTheme: CardThemeData(
          color: const Color(0xFF1A1A1A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0x38FF6B1A), width: 1),
          ),
          elevation: 0,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF111111),
          titleTextStyle: TextStyle(
            color: Color(0xFFFF6B1A),
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Montserrat',
          ),
          iconTheme: IconThemeData(color: Color(0xFFFF6B1A)),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFFF5F1EA)),
          bodyLarge: TextStyle(color: Color(0xFFF5F1EA)),
          bodySmall: TextStyle(color: Color(0xD9F5F1EA)),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('My Profile')),
        body: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ProfileCard(),
              SizedBox(height: 16),
              StatsRow(),
              SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'About Me',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFFFF6B1A),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "I'm a 20-year-old Software Engineering student at "
                        "Central Philippine University from Iloilo City. "
                        "I enjoy PC building, calisthenics, fighting games, "
                        "and nature walks when stressed.",
                        style: TextStyle(color: Color(0xD9F5F1EA)),
                      ),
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

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: const Color(0xFFFF6B1A),
              backgroundImage: const AssetImage('Sherwin_TransparentBG1.webp'),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFFF6B1A), width: 2),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Sherwin Sid S. Sañol',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF5F1EA),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Software Engineering Student',
                  style: TextStyle(fontSize: 14, color: Color(0xD9F5F1EA)),
                ),
                const Text(
                  'sherwinsid.sanol-25@cpu.edu.ph',
                  style: TextStyle(fontSize: 14, color: Color(0xD9F5F1EA)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFF5F1EA),
                ),
              ),
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: Color(0xD9F5F1EA)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: Row(
        children: [
          _statCard('8', 'Posts'),
          _statCard('244', 'Followers'),
          _statCard('290', 'Following'),
        ],
      ),
    );
  }
}
