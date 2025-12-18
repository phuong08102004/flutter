import 'package:flutter/material.dart';
import 'bmi.dart';
import 'feedback.dart';

class Bai9Page extends StatelessWidget {
  const Bai9Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 9 - BMI & Feedback'),
        leading: BackButton(),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            child: const Text('▶ Chạy BMI'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BmiPage()),
              );
            },
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            child: const Text('▶ Chạy Feedback'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FeedbackPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
