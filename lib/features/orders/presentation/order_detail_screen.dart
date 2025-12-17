import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mamma_mias_pizza_palace/core/utils/string_constraints.dart';
import 'package:mamma_mias_pizza_palace/features/orders/presentation/widgets/stepper.dart';

import '../../../core/utils/font_constraints.dart';
import '../data/models/order.dart';
import '../providers/orders_provider.dart';

class OrderDetailsScreen extends ConsumerWidget {
  final String orderId;

  const OrderDetailsScreen({
    super.key,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(ordersProvider);

    return Scaffold(
      /// ===== Appbar ====
      appBar: AppBar(
        title: Text(
          orderId,
          style: TextStyle(
              fontSize: 20,
              // fontWeight: FontWeight.w600,
              fontFamily: AppFont.latoSemiBold),
        ),
        centerTitle: true,
        // titleSpacing: 0,
        backgroundColor: Colors.orangeAccent,
      ),
      body: ordersAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (orders) {
          final order = orders.firstWhere((o) => o.id == orderId);
          final activeStep = _stepIndexFromStatus(order.status);

          return Padding(
            padding: const EdgeInsets.only(top: 18, left: 16, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ===== Header =====
                Row(
                  children: [
                    Hero(
                      tag: order.id,
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: order.status.color.withOpacity(0.15),
                        child: Icon(
                          Icons.local_pizza,
                          size: 28,
                          color: order.status.color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.customerName,
                          style: TextStyle(
                              fontSize: 18.5,
                              fontWeight: FontWeight.w600,
                              fontFamily: AppFont.latoSemiBold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          order.pizzaType,
                          style: TextStyle(
                              fontSize: 13.5, fontFamily: AppFont.latoRegular),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                /// ===== Stepper =====
                Padding(
                  padding: const EdgeInsets.only(top: 25, left: 14),
                  child: OrderStatusStepper(activeStep: activeStep),
                ),

                const Spacer(),

                /// ===== Stage change button =====
                SafeArea(
                    top: false, // we only care about bottom
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.orange.shade400,
                        ),
                        icon: order.status == OrderStatus.delivered
                            ? const SizedBox.shrink()
                            : const Icon(Icons.arrow_forward_rounded),
                        label: Padding(
                          padding: const EdgeInsets.only(bottom: 3),
                          child: Text(
                            order.status == OrderStatus.delivered
                                ? StringConstraints.orderCompleted
                                : StringConstraints.moveToNextStage,
                            style: TextStyle(
                                fontSize: 15, fontFamily: AppFont.latoSemiBold),
                          ),
                        ),
                        onPressed: order.status == OrderStatus.delivered
                            ? null
                            : () {
                                ref
                                    .read(ordersProvider.notifier)
                                    .moveToNextStatus(order);
                              },
                      ),
                    ))
              ],
            ),
          );
        },
      ),
    );
  }

  /// ===== Status → Step Index =====
  int _stepIndexFromStatus(OrderStatus status) {
    switch (status) {
      case OrderStatus.preparing:
        return 1;
      case OrderStatus.onTheWay:
        return 2;
      case OrderStatus.delivered:
        return 3;
    }
  }
}
