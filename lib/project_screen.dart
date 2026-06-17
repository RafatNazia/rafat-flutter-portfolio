import 'package:flutter/material.dart';
import 'skills_screen.dart';

class ProjectScreen extends StatelessWidget {
  const ProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Projects"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: ListTile(
              title: Text("Attestation Portal"),
              subtitle: Text(
                "Spring Boot + HTML + CSS + JavaScript",
              ),
            ),
          ),

          SizedBox(height: 10),

          Card(
            child: ListTile(
              title: Text("Flutter Portfolio App"),
              subtitle: Text(
                "Built using Flutter & Dart",
              ),
            ),
          ),

          SizedBox(height: 10),

          Card(
            child: ListTile(
              title: Text("Bhagalpuri Textile Website"),
              subtitle: Text(
                "Website Enhancement Project",
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
  child: ListTile(
    title: Text("Weather App"),
    subtitle: Text("HTML/CSS + OpenWeather API"),
  ),
),

SizedBox(height: 10),

Card(
  child: ListTile(
    title: Text("Tic Tac Toe Game"),
    subtitle: Text("HTML + CSS"),
  ),
),

ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SkillsScreen(),
      ),
    );
  },
  child: const Text("View Skills"),
),
        ],
      ),
    );
  }
}