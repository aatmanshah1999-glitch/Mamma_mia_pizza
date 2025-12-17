import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'models/order.dart';

final ordersRepositoryProvider = Provider<OrdersRepository>((ref) {
  return OrdersRepository();
});

class OrdersRepository {
  Future<List<Order>> fetchOrders() async {
    await Future.delayed(const Duration(seconds: 1)); // simulate API
    final jsonString = await rootBundle.loadString(
      'lib/features/orders/data/mock/orders_mock.json',
    );
    final List decoded = jsonDecode(jsonString);
    return decoded.map((e) => Order.fromJson(e)).toList();
  }
}
