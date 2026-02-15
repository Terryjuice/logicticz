import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../services/mock_database.dart';

class OrderFeedScreen extends StatelessWidget {
  const OrderFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = MockDatabase.getOrders();
    return Column(
      children: [
        Container(
          color: Colors.grey[200],
          padding: const EdgeInsets.all(10),
          child: const Row(children: [Icon(Icons.gps_fixed, size: 16), Text(' Грузы рядом: Алматы')]),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, i) => Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                title: Text('${orders[i].from} ➝ ${orders[i].to}', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${orders[i].cargo} | ${orders[i].truck}'),
                trailing: Text(
                  '${orders[i].price} ₸',
                  style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                ),
                onTap: () => _showOrderDetails(context, orders[i]),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showOrderDetails(BuildContext context, Order order) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Заказ от ${order.senderName}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _action(Icons.call, 'Позвонить'),
                _action(Icons.chat, 'Чат'),
                _action(Icons.assignment, 'Договор'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _action(IconData icon, String label) => Column(children: [CircleAvatar(child: Icon(icon)), Text(label)]);
}
