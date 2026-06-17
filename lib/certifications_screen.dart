import 'package:flutter/material.dart';

class CertificationsScreen extends StatelessWidget {
  const CertificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final certifications = [
      "Core Java",
      "Database Management Essentials",
      "Data Analytics Essentials",
      "Introduction to Data Science",
      "Linux Fundamentals",
      "Object-Oriented Programming with Java",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Certifications"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: certifications.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.workspace_premium),
              title: Text(certifications[index]),
            ),
          );
        },
      ),
    );
  }
}