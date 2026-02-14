import 'package:flutter/material.dart';
import 'main_scaffold.dart';

class AuthScreen extends StatelessWidget {
  final bool isDriver;
  const AuthScreen({super.key, required this.isDriver});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Вход')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const TextField(decoration: InputDecoration(labelText: 'Введите номер телефона', prefixText: '+7 ')),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _showSmsDialog(context),
                child: const Text('ПОЛУЧИТЬ КОД'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSmsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('СМС-подтверждение'),
        content: const TextField(decoration: InputDecoration(hintText: 'Код из СМС')),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => MainScaffold(isDriver: isDriver)),
                (route) => false,
              );
            },
            child: const Text('ВХОД'),
          ),
        ],
      ),
    );
  }
}
