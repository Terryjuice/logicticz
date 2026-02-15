import 'package:flutter/material.dart';

class RegistrationScreen extends StatelessWidget {
  final bool isDriver;
  const RegistrationScreen({super.key, required this.isDriver});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профиль')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.camera_alt, size: 40)),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(labelText: 'Ф.И.О.')),
            const TextField(decoration: InputDecoration(labelText: 'ИИН')),
            if (isDriver) ...[
              const TextField(decoration: InputDecoration(labelText: 'Марка авто')),
              const TextField(decoration: InputDecoration(labelText: 'Техпаспорт')),
            ] else ...[
              const TextField(decoration: InputDecoration(labelText: 'Название компании (если Юр.лицо)')),
            ],
            const SizedBox(height: 20),
            ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.upload), label: const Text('Загрузить документы')),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('СОХРАНИТЬ')),
            ),
          ],
        ),
      ),
    );
  }
}
