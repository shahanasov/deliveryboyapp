import 'package:deliveryboyapp/model/models/order_item_model.dart';
import 'package:deliveryboyapp/model/models/order_model.dart';

// class OrderService {
//   final _db = FirebaseFirestore.instance;

//   Future<List<OrderModel>> fetchOrders() async {
//     try {
//       final snapshot = await _db.collection("orders").get();

//       return snapshot.docs.map((doc) {
//         return OrderModel.fromMap(doc.data(), doc.id);
//       }).toList();
//     } catch (e) {
//       print("Error fetching orders: $e");
//       return [];
//     }
//   }
// }



class OrderService {
  Future<List<OrderModel>> fetchOrders() async {
    await Future.delayed(const Duration(seconds: 1)); // mimic API delay

    return [
      OrderModel(
        id: "ORD123",
        customerName: "Akhil",
        customerPhone: "9876543210",
        deliveryAddress: "Kochi, Kerala",
        latitude: 9.9312,
        longitude: 76.2673,
        items: [
          OrderItem(name: "Biriyani", qty: 2, price: 180),
          OrderItem(name: "Pepsi", qty: 1, price: 40),
        ],
        totalPrice: 400,
        status: "pending",
        assignedTo: "deliveryBoy01",
      ),
      OrderModel(
        id: "ORD124",
        customerName: "Sneha",
        customerPhone: "9123456780",
        deliveryAddress: "Calicut, Kerala",
        latitude: 11.2588,
        longitude: 75.7804,
        items: [
          OrderItem(name: "Pizza", qty: 1, price: 250),
          OrderItem(name: "Garlic Bread", qty: 1, price: 120),
        ],
        totalPrice: 370,
        status: "accepted",
        assignedTo: "deliveryBoy02",
      ),
    ];
  }
}
