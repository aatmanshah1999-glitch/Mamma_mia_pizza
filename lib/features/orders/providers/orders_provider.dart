import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/order.dart';
import '../data/orders_repository.dart';

final ordersProvider = AsyncNotifierProvider<OrdersNotifier, List<Order>>(
  OrdersNotifier.new,
);

class OrdersNotifier extends AsyncNotifier<List<Order>> {
  @override
  Future<List<Order>> build() async {
    return ref.read(ordersRepositoryProvider).fetchOrders();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(build);
  }

  void moveToNextStatus(Order order) {
    state.whenData((orders) {
      state = AsyncValue.data([
        for (final o in orders)
          if (o.id == order.id) o.copyWith(status: o.status.next()) else o
      ]);
    });
  }
}
