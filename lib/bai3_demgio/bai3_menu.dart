import 'package:flutter/material.dart';
import 'color_changer.dart';
import 'countdown_timer.dart';
import 'counter_app.dart';

class Bai3MenuScreen extends StatelessWidget {
  const Bai3MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 3 - Đếm giờ & Bộ đếm'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _menuButton(
              context,
              icon: Icons.color_lens,
              text: 'Đổi màu nền',
              screen: const ColorChangerScreen(),
            ),
            const SizedBox(height: 20),
            _menuButton(
              context,
              icon: Icons.timer,
              text: 'Đếm ngược thời gian',
              screen: const CountdownTimerScreen(),
            ),
            const SizedBox(height: 20),
            _menuButton(
              context,
              icon: Icons.exposure,
              text: 'Ứng dụng đếm số',
              screen: const CounterApp(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuButton(
    BuildContext context, {
    required IconData icon,
    required String text,
    required Widget screen,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        icon: Icon(icon, size: 24),
        label: Text(text, style: const TextStyle(fontSize: 18)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue[700],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => screen),
          );
        },
      ),
    );
  }
}
