import 'package:flutter/material.dart';
import 'package:mamma_mias_pizza_palace/core/utils/font_constraints.dart';

import '../../data/models/order.dart';
import '../order_detail_screen.dart';

class OrderCard extends StatelessWidget {
  final Order order;

  const OrderCard({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      /// Navigation push
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => OrderDetailsScreen(orderId: order.id),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              /// HERO
              Hero(
                tag: order.id,
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: order.status.color.withOpacity(0.15),
                  child: Icon(
                    Icons.local_pizza,
                    color: order.status.color,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              ///Customer Name & Pizza Type
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.customerName,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFont.latoSemiBold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      order.pizzaType,
                      style: TextStyle(
                          fontSize: 14, fontFamily: AppFont.latoRegular),
                    ),
                  ],
                ),
              ),

              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}
