class OrderModel {
  final String name;
  final double price;
  int quantity = 0;

  OrderModel({required this.name, required this.price, required this.quantity});

  double get total => price * quantity;
}
