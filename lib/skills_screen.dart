import 'package:flutter/material.dart';
import 'certifications_screen.dart';
class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = [
      "Java",
      "Flutter",
      "Dart",
      "Spring Boot",
      "HTML",
      "CSS",
      "JavaScript",
      "Git",
      "GitHub",
      "REST APIs",
      "AI / ML",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Skills"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
 body: ListView(
  padding: const EdgeInsets.all(20),
  children: [
    ...skills.map(
      (skill) => Card(
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          leading: const Icon(
            Icons.check_circle,
            color: Colors.deepPurple,
          ),
          title: Text(skill),
        ),
      ),
    ),

    const SizedBox(height: 20),

    ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const CertificationsScreen(),
          ),
        );
      },
      child: const Text("View Certifications"),
    ),
  ],
),
    );
  }
}