import 'package:deliveryboyapp/model/models/order_item_model.dart';

class OrderModel {
  final String id;
  final String customerName;
  final String customerPhone;
  final String deliveryAddress;
  final double? latitude;
  final double? longitude;
  final List<OrderItem> items;
  final double totalPrice;
  final String status; // pending / accepted / picked / delivered / cancelled
  final String? assignedTo; // deliveryBoyId
  // final DateTime createdAt;
  // final DateTime? deliveredAt;

  OrderModel({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.deliveryAddress,
    this.latitude,
    this.longitude,
    required this.items,
    required this.totalPrice,
    required this.status,
    this.assignedTo,
    // required this.createdAt,
    // this.deliveredAt,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map, String documentId) {
    return OrderModel(
      id: documentId,
      customerName: map['customerName'] ?? '',
      customerPhone: map['customerPhone'] ?? '',
      deliveryAddress: map['deliveryAddress'] ?? '',
      latitude: (map['location']?['latitude']),
      longitude: (map['location']?['longitude']),
      items: (map['items'] as List<dynamic>?)
              ?.map((item) => OrderItem.fromMap(item))
              .toList() ??
          [],
      totalPrice: (map['totalPrice'] ?? 0).toDouble(),
      status: map['status'] ?? 'pending',
      assignedTo: map['assignedTo'],
      // createdAt: (map['createdAt'] as Timestamp).toDate(),
      // deliveredAt: map['deliveredAt'] != null
      //     ? (map['deliveredAt'] as Timestamp).toDate()
      //     : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'customerName': customerName,
      'customerPhone': customerPhone,
      'deliveryAddress': deliveryAddress,
      'location': {
        'latitude': latitude,
        'longitude': longitude,
      },
      'items': items.map((e) => e.toMap()).toList(),
      'totalPrice': totalPrice,
      'status': status,
      'assignedTo': assignedTo,
      // 'createdAt': createdAt,
      // 'deliveredAt': deliveredAt,
    };
  }
}


