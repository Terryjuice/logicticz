import 'package:flutter/material.dart';
import 'role_selection_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Spacer(),
              const Icon(Icons.local_shipping, size: 80, color: Color(0xFF1A237E)),
              const Text(
                'SENDER',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
              ),
              const Text('Грузоперевозки по РК и СНГ', style: TextStyle(color: Colors.grey)),
              const Spacer(),
              _step('1. Создай заказ у нас', Icons.add_box_outlined),
              _step('2. Выбери машину онлайн', Icons.search),
              _step('3. Заключи сделку', Icons.handshake_outlined),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
                  ),
                  child: const Text('НАЧАТЬ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _step(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1A237E)),
          const SizedBox(width: 15),
          Text(text, style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
