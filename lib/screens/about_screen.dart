import 'package:flutter/material.dart';


class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Daily Quote is a simple beginner Flutter app.\n\n'
              '• Tap “New Quote” to see another quote.\n'
              '• Tap the heart to add/remove favorites.\n\n'
              'Built for practice: navigation, state, and widgets.',
        ),
      ),
    );
  }
}