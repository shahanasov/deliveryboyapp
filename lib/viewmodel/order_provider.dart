import 'package:deliveryboyapp/model/services/order_services.dart';
import 'package:flutter/material.dart';
import 'package:deliveryboyapp/model/models/order_model.dart';

class OrderProvider with ChangeNotifier {
  final OrderService _orderService = OrderService();

  List<OrderModel> _orders = [];
  bool _isLoading = false;

  List<OrderModel> get orders => _orders;
  bool get isLoading => _isLoading;

  Future<void> loadOrders() async {
    _isLoading = true;
    notifyListeners();

    _orders = await _orderService.fetchOrders();

    _isLoading = false;
    notifyListeners();
  }
}
