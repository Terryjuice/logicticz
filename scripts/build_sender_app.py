import os
from textwrap import dedent

PROJECT_NAME = "sender_app"

files = {
    "lib/models/order_model.dart": """
class Order {
  final String id, from, to, date, cargo, truck, payment, senderName, weight, volume, loadType;
  final int price;

  Order({
    required this.id,
    required this.from,
    required this.to,
    required this.date,
    required this.cargo,
    required this.truck,
    required this.volume,
    required this.weight,
    required this.price,
    required this.payment,
    required this.senderName,
    required this.loadType,
  });
}
""",
    "lib/services/mock_database.dart": """
import '../models/order_model.dart';

class MockDatabase {
  static final List<Order> _orders = [
    Order(
      id: '1',
      from: 'Алматы',
      to: 'Шымкент',
      date: '01.09.2025',
      cargo: 'Мебель',
      truck: 'Газель',
      volume: '15',
      weight: '500',
      price: 250000,
      payment: 'Безнал',
      senderName: 'Асель',
      loadType: 'Задняя',
    ),
    Order(
      id: '2',
      from: 'Астана',
      to: 'Павлодар',
      date: '03.09.2025',
      cargo: 'Техника',
      truck: 'Фура',
      volume: '80',
      weight: '15000',
      price: 400000,
      payment: 'Нал',
      senderName: 'Иван',
      loadType: 'Верхняя',
    ),
  ];

  static List<Order> getOrders() => _orders;
  static void addOrder(Order order) => _orders.insert(0, order);
}
""",
    "lib/main.dart": """
import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';

void main() => runApp(const SenderApp());

class SenderApp extends StatelessWidget {
  const SenderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SENDER',
      theme: ThemeData(
        primaryColor: const Color(0xFF1A237E),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A237E)),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1A237E),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ),
      home: const OnboardingScreen(),
    );
  }
}
""",
    "lib/screens/onboarding_screen.dart": """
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
""",
    "lib/screens/role_selection_screen.dart": """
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
""",
    "lib/screens/auth_screen.dart": """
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
""",
    "lib/screens/main_scaffold.dart": """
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
""",
    "lib/screens/order_feed_screen.dart": """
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
""",
    "lib/screens/create_order_screen.dart": """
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
""",
    "lib/screens/calculator_screen.dart": """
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
""",
    "lib/screens/registration_screen.dart": """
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
""",
    "pubspec.yaml": """
name: sender_app
description: Full SENDER Mock MVP
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter

flutter:
  uses-material-design: true
""",
}


def build() -> None:
  root = os.path.abspath(PROJECT_NAME)
  os.makedirs(root, exist_ok=True)

  print(f"🛠 Запуск сборки ПОЛНОГО проекта SENDER в: {root}")
  for rel_path, content in files.items():
    full_path = os.path.join(root, rel_path)
    os.makedirs(os.path.dirname(full_path), exist_ok=True)
    with open(full_path, "w", encoding="utf-8") as f:
      f.write(dedent(content).lstrip("\n"))
    print(f"✅ Готов: {os.path.relpath(full_path, root)}")

  print("\n💎 ГОТОВО! Полная mock-структура создана.")
  print("Дальше запустите:")
  print("  cd sender_app")
  print("  flutter pub get")
  print("  flutter run -d chrome")


if __name__ == "__main__":
  build()
