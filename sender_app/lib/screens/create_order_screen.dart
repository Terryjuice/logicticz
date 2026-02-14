import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../services/mock_database.dart';

class CreateOrderScreen extends StatefulWidget {
  const CreateOrderScreen({super.key});

  @override
  State<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  final _from = TextEditingController();
  final _to = TextEditingController();
  final _cargo = TextEditingController();
  final _weight = TextEditingController();
  final _volume = TextEditingController();
  final _price = TextEditingController();

  @override
  void dispose() {
    _from.dispose();
    _to.dispose();
    _cargo.dispose();
    _weight.dispose();
    _volume.dispose();
    _price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Создать заказ')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _field(_from, 'Город погрузки'),
            _field(_to, 'Город отгрузки'),
            _field(_cargo, 'Описание груза'),
            Row(
              children: [
                Expanded(child: _field(_weight, 'Вес (кг)')),
                const SizedBox(width: 10),
                Expanded(child: _field(_volume, 'Объем (м³)')),
              ],
            ),
            _field(_price, 'Ваша цена (₸)'),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _publish,
                child: const Text('ОПУБЛИКОВАТЬ'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(controller: controller, decoration: InputDecoration(labelText: label)),
    );
  }

  void _publish() {
    final price = int.tryParse(_price.text);
    if (_from.text.trim().isEmpty || _to.text.trim().isEmpty || _cargo.text.trim().isEmpty || price == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Заполните обязательные поля и укажите корректную цену')),
      );
      return;
    }

    MockDatabase.addOrder(
      Order(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        from: _from.text.trim(),
        to: _to.text.trim(),
        date: 'Сегодня',
        cargo: _cargo.text.trim(),
        truck: 'Любой',
        volume: _volume.text.trim().isEmpty ? '0' : _volume.text.trim(),
        weight: _weight.text.trim().isEmpty ? '0' : _weight.text.trim(),
        price: price,
        payment: 'Нал',
        senderName: 'Я',
        loadType: 'Любая',
      ),
    );

    Navigator.pop(context);
  }
}
