import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Crop Advisory'),
        backgroundColor: Colors.green.shade700,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Welcome message and purpose
            const Text(
              'Welcome to Smart Crop Advisory',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              'Empowering small and marginal farmers with real-time, intelligent, and inclusive solutions.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Features Section
            const Text(
              'Features',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),

            _FeatureTile(
              icon: Icons.language,
              title: 'Multilingual Onboarding',
              description:
                  'Choose your preferred language. Speak in your mother tongue for instant advice.',
              onTap: () {
                // Implement onboarding navigation
                // Navigator.of(context).pushNamed('/onboarding');
              },
            ),

            _FeatureTile(
              icon: Icons.wb_sunny,
              title: 'Weather & Advisory',
              description:
                  'Current weather, 3-day forecast, and actionable farming advisories.',
              onTap: () {
                Navigator.of(context).pushNamed('/weather');
              },
            ),

            _FeatureTile(
              icon: Icons.chat_bubble_outline,
              title: 'Multilingual Chatbot',
              description:
                  'Ask region-specific farming questions anytime, anywhere.',
              onTap: () {
                Navigator.of(context).pushNamed('/chat');
              },
            ),

            _FeatureTile(
              icon: Icons.camera_alt,
              title: 'Crop Doctor Camera',
              description:
                  'Identify crop diseases with high accuracy and get treatment tips.',
              onTap: () {
                Navigator.of(context).pushNamed('/camera');
              },
            ),

            _FeatureTile(
              icon: Icons.dashboard_customize,
              title: 'User Dashboard',
              description:
                  'Track farm stats, weather alerts, and your achievements.',
              onTap: () {
                Navigator.of(context).pushNamed('/profile');
              },
            ),

            _FeatureTile(
              icon: Icons.history,
              title: 'History',
              description: 'View your past disease detections and advisories.',
              onTap: () {
                Navigator.of(context).pushNamed('/history');
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        leading: Icon(icon, size: 40, color: Colors.green.shade700),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          description,
          style: const TextStyle(color: Colors.black54),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
