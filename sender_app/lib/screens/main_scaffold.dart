import 'package:flutter/material.dart';
import 'order_feed_screen.dart';
import 'create_order_screen.dart';
import 'calculator_screen.dart';
import 'registration_screen.dart';

class MainScaffold extends StatefulWidget {
  final bool isDriver;
  const MainScaffold({super.key, required this.isDriver});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.isDriver ? 'Поиск заказов' : 'SENDER')),
      drawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF1A237E)),
              accountName: Text('Александр'),
              accountEmail: Text('sender@cargo.kz'),
              currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Мой профиль'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => RegistrationScreen(isDriver: widget.isDriver)),
              ),
            ),
            if (!widget.isDriver)
              ListTile(
                leading: const Icon(Icons.add_circle),
                title: const Text('Создать заказ'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CreateOrderScreen()),
                ),
              ),
            ListTile(
              leading: const Icon(Icons.calculate),
              title: const Text('Калькулятор м³'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CalculatorScreen()),
              ),
            ),
            ListTile(leading: const Icon(Icons.star), title: const Text('Подписка (Скидка 53%)'), onTap: () {}),
            const Divider(),
            ListTile(leading: const Icon(Icons.help), title: const Text('Помощь'), onTap: () {}),
          ],
        ),
      ),
      body: widget.isDriver ? const OrderFeedScreen() : _buildSenderHome(),
      floatingActionButton: !widget.isDriver
          ? FloatingActionButton(
              backgroundColor: const Color(0xFF1A237E),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreateOrderScreen()),
              ),
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }

  Widget _buildSenderHome() {
    return const Center(
      child: Text('У вас нет активных заказов.\nНажмите +, чтобы создать.', textAlign: TextAlign.center),
    );
  }
}
