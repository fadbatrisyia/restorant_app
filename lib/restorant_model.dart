//1
class Food {
  final String name;
  final double price;
  final String description;

  Food({
    required this.name,
    required this.price,
    required this.description,
  });
}

class Order {
  final String foodName;
  final String customerName;
  final int quantity;
  final String orderType;
  final double total;

  Order({
    required this.foodName,
    required this.customerName,
    required this.quantity,
    required this.orderType,
    required this.total,
  });
}