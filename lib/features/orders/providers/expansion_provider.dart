import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/order.dart';

final orderSectionExpansionProvider =
    StateProvider<Map<OrderStatus, bool>>((ref) {
  return {
    OrderStatus.preparing: true,
    OrderStatus.onTheWay: true,
    OrderStatus.delivered: true,
  };
});
