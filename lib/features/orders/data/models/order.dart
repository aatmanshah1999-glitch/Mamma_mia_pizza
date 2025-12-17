import 'package:flutter/material.dart';

enum OrderStatus {
  preparing,
  onTheWay,
  delivered;

  String get label {
    switch (this) {
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.onTheWay:
        return 'On the Way';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }

  Color get color {
    switch (this) {
      case OrderStatus.preparing:
        return Colors.orange;
      case OrderStatus.onTheWay:
        return Colors.blue;
      case OrderStatus.delivered:
        return Colors.green;
    }
  }

  OrderStatus next() {
    switch (this) {
      case OrderStatus.preparing:
        return OrderStatus.onTheWay;
      case OrderStatus.onTheWay:
        return OrderStatus.delivered;
      case OrderStatus.delivered:
        return OrderStatus.delivered;
    }
  }
}

class Order {
  final String id;
  final String customerName;
  final String pizzaType;
  final OrderStatus status;

  const Order({
    required this.id,
    required this.customerName,
    required this.pizzaType,
    required this.status,
  });

  Order copyWith({OrderStatus? status}) =>
      Order(
        id: id,
        customerName: customerName,
        pizzaType: pizzaType,
        status: status ?? this.status,
      );

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      customerName: json['customerName'],
      pizzaType: json['pizzaType'],
      status: OrderStatus.values.byName(json['status']),
    );
  }
}