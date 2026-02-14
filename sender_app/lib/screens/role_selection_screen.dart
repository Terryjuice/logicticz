import 'package:flutter/material.dart';
import 'auth_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('КЕМ ВЫ ЯВЛЯЕТЕСЬ?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            _btn(context, 'ГРУЗОПЕРЕВОЗЧИК', Icons.local_shipping, true),
            const SizedBox(height: 20),
            _btn(context, 'ГРУЗООТПРАВИТЕЛЬ', Icons.person, false),
          ],
        ),
      ),
    );
  }

  Widget _btn(BuildContext context, String title, IconData icon, bool isDriver) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.all(16),
          side: const BorderSide(color: Color(0xFF1A237E)),
        ),
        icon: Icon(icon, color: const Color(0xFF1A237E)),
        label: Text(title, style: const TextStyle(color: Color(0xFF1A237E))),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AuthScreen(isDriver: isDriver)),
        ),
      ),
    );
  }
}
