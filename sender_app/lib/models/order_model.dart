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
