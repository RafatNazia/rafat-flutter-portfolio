import 'certifications_screen.dart';
import 'skills_screen.dart';
import 'project_screen.dart';
import 'about_screen.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;
  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: ProfilePage(onToggleTheme: _toggleTheme, isDarkMode: _isDarkMode),
    );
  }
}

class ProfilePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;
  const ProfilePage({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── Gradient SliverAppBar ──────────────────────────────────────
          SliverAppBar(
            expandedHeight: 100,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: const Text(
                "Rafat Profile",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF4A148C), Color(0xFF7B1FA2), Color(0xFF9C27B0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                tooltip: widget.isDarkMode ? "Light mode" : "Dark mode",
                icon: Icon(
                  widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                  color: Colors.white,
                ),
                onPressed: widget.onToggleTheme,
              ),
            ],
          ),
          // ── Body Content ───────────────────────────────────────────────
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SlideTransition(
                position: _slideAnim,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    children: [
                      // Avatar with gradient ring
                      _buildAvatar(),
                      const SizedBox(height: 20),
                      // Name & title
                      Text(
                        "Rafat Nazia",
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Flutter Developer 🚀",
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: colorScheme.primary,
                            ),
                      ),
                      const SizedBox(height: 24),
                      // Stats row
                      _buildStatsRow(colorScheme),
                      const SizedBox(height: 28),
                      // Skills section
                      _buildSectionTitle(context, "Skills"),
                      const SizedBox(height: 12),
                      _buildSkillChips(colorScheme),
                      const SizedBox(height: 28),
                      // Contact section
                      _buildSectionTitle(context, "Contact"),
                      const SizedBox(height: 12),
                      _buildContactCards(colorScheme),
                      const SizedBox(height: 28),
                      // CTA button
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AboutScreen(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.waving_hand),
                          label: const Text("Say Hello"),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFF7B1FA2), Color(0xFF00BCD4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const CircleAvatar(
        radius: 60,
        backgroundColor: Colors.white,
        child: Icon(Icons.person, size: 70, color: Color(0xFF7B1FA2)),
      ),
    );
  }

  Widget _buildStatsRow(ColorScheme colorScheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _statItem("5+", "Projects", colorScheme),
        _divider(),
        _statItem("1+", "Years Exp", colorScheme),
        _divider(),
        _statItem("4", "Tech Stacks", colorScheme),
      ],
    );
  }

  Widget _statItem(String value, String label, ColorScheme colorScheme) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: colorScheme.primary,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
      ],
    );
  }

  Widget _divider() {
    return Container(width: 1, height: 40, color: Colors.grey.withOpacity(0.4));
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 22,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }

  Widget _buildSkillChips(ColorScheme colorScheme) {
    final skills = [
      ("Java", Icons.coffee),
      ("Flutter", Icons.phone_android),
      ("Spring Boot", Icons.cloud),
      ("AI / ML", Icons.auto_awesome),
      ("Dart", Icons.code),
      ("REST APIs", Icons.api),
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: skills
          .map(
            (s) => Chip(
              avatar: Icon(s.$2, size: 16, color: colorScheme.onPrimaryContainer),
              label: Text(s.$1),
              backgroundColor: colorScheme.primaryContainer,
              labelStyle: TextStyle(
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w600,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            ),
          )
          .toList(),
    );
  }

  Widget _buildContactCards(ColorScheme colorScheme) {
    final contacts = [
      (
        Icons.email_outlined,
        "Email",
        "rafatnazia4@gmail.com",
        "mailto:rafatnazia4@gmail.com",
        Colors.red.shade400,
      ),
      (
        Icons.work_outline,
        "LinkedIn",
        "linkedin.com/in/rafatnazia",
        "https://www.linkedin.com/in/rafatnazia/",
        Colors.blue.shade600,
      ),
      (
        Icons.code,
        "GitHub",
        "github.com/rafatnazia",
        "https://github.com/rafatnazia",
        Colors.grey.shade700,
      ),
    ];

    return Column(
      children: contacts.map((c) {
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            onTap: () => openUrl(c.$4),
            leading: CircleAvatar(
              backgroundColor: c.$5.withOpacity(0.15),
              child: Icon(c.$1, color: c.$5),
            ),
            title: Text(c.$2, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(c.$3, style: const TextStyle(fontSize: 12)),
            trailing: Icon(Icons.arrow_forward_ios, size: 14, color: colorScheme.primary),
          ),
        );
      }).toList(),
    );
  }
}