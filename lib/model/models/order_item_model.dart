class OrderItem {
  final String name;
  final int qty;
  final double price;

  OrderItem({
    required this.name,
    required this.qty,
    required this.price, 
  });

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      name: map['name'] ?? '',
      qty: map['qty'] ?? 0,
      price: (map['price'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'qty': qty,
      'price': price,
    };
  }
}
