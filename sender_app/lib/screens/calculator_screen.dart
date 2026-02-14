import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _l = TextEditingController();
  final _w = TextEditingController();
  final _h = TextEditingController();
  double _res = 0;

  @override
  void dispose() {
    _l.dispose();
    _w.dispose();
    _h.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Калькулятор')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('Введите параметры коробки (см)', style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(controller: _l, decoration: const InputDecoration(labelText: 'Длина')),
            TextField(controller: _w, decoration: const InputDecoration(labelText: 'Ширина')),
            TextField(controller: _h, decoration: const InputDecoration(labelText: 'Высота')),
            const SizedBox(height: 20),
            Text('Объем: ${_res.toStringAsFixed(4)} м³', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final l = double.tryParse(_l.text) ?? 0;
                final w = double.tryParse(_w.text) ?? 0;
                final h = double.tryParse(_h.text) ?? 0;
                setState(() => _res = (l * w * h) / 1000000);
              },
              child: const Text('РАССЧИТАТЬ'),
            ),
          ],
        ),
      ),
    );
  }
}
