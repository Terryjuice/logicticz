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
