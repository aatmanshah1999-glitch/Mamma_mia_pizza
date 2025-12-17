import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mamma_mias_pizza_palace/core/utils/string_constraints.dart';
import 'package:mamma_mias_pizza_palace/features/orders/presentation/widgets/order_card.dart';
import 'package:mamma_mias_pizza_palace/features/orders/presentation/widgets/stages_header.dart';

import '../../../core/utils/font_constraints.dart';
import '../data/models/order.dart';
import '../providers/expansion_provider.dart';
import '../providers/orders_provider.dart';

class OrderListScreen extends ConsumerWidget {
  const OrderListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(ordersProvider);
    final expandedSections = ref.watch(orderSectionExpansionProvider);

    return Scaffold(
      /// ===== Appbar ====
      appBar: AppBar(
        title: Text(StringConstraints.appName,
            style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w600,
                fontFamily: AppFont.latoSemiBold)),
        centerTitle: true,
        backgroundColor: Colors.orangeAccent,
      ),
      body: ordersAsync.when(
        loading: () => const Center(
            child: CircularProgressIndicator(
          color: Colors.orangeAccent,
        )),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (orders) {
          return RefreshIndicator(
            color: Colors.orangeAccent,
            onRefresh: () async {
              ref.read(ordersProvider.notifier).refresh();
            },
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: OrderStatus.values.length,
              itemBuilder: (context, index) {
                final status = OrderStatus.values[index];
                final isExpanded = expandedSections[status] ?? false;

                final sectionOrders =
                    orders.where((o) => o.status == status).toList();

                if (sectionOrders.isEmpty) {
                  return const SizedBox.shrink();
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// ===== Stages and count =====
                    SectionHeader(
                      status: status,
                      isExpanded: isExpanded,
                      count: sectionOrders.length,
                      onTap: () {
                        ref
                            .read(
                              orderSectionExpansionProvider.notifier,
                            )
                            .update((state) => {
                                  ...state,
                                  status: !isExpanded,
                                });
                      },
                    ),

                    /// ===== Orders List =====
                    AnimatedCrossFade(
                      duration: const Duration(milliseconds: 300),
                      crossFadeState: isExpanded
                          ? CrossFadeState.showFirst
                          : CrossFadeState.showSecond,
                      firstChild: Column(
                        children: sectionOrders
                            .map(
                              (order) => OrderCard(order: order),
                            )
                            .toList(),
                      ),
                      secondChild: const SizedBox.shrink(),
                    ),
                    const SizedBox(height: 16),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
