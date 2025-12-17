import 'package:flutter/material.dart';
import 'package:mamma_mias_pizza_palace/core/utils/font_constraints.dart';
import 'package:mamma_mias_pizza_palace/core/utils/string_constraints.dart';

import 'animeted_cliprrect.dart';
import 'doted_line.dart';

class OrderStatusStepper extends StatelessWidget {
  final int activeStep;

  const OrderStatusStepper({super.key, required this.activeStep});

  @override
  Widget build(BuildContext context) {
    final steps = [
      StringConstraints.orderPlaced,
      StringConstraints.preparing,
      StringConstraints.outForDelivery,
      StringConstraints.delivered,
    ];

    return Column(
      children: List.generate(steps.length, (index) {
        final isCompleted = index < activeStep;
        final isActive = index == activeStep;
        final isLast = index == steps.length - 1;

        final showCheck = isCompleted || (isLast && isActive);

        final Color color = showCheck
            ? Colors.green
            : isActive
                ? Colors.orange
                : Colors.grey.shade400;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ===== Left: Circle + Line =====
            Column(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: color,
                  child: showCheck
                      ? const Icon(Icons.check, size: 16, color: Colors.white)
                      : Text(
                          '${index + 1}',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 14),
                        ),
                ),
                if (!isLast)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: SizedBox(
                      height: 60,
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          // Base grey line
                          DottedLine(
                            height: 60,
                            color: Colors.grey.shade300,
                          ),

                          // Animated green fill
                          AnimatedClipRect(
                            isVisible: isCompleted,
                            child: DottedLine(
                              height: 60,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(width: 16),

            /// ===== Right: Text =====
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                steps[index],
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: showCheck || isActive
                        ? FontWeight.w600
                        : FontWeight.w400,
                    color: showCheck
                        ? Colors.green
                        : isActive
                            ? Colors.orange
                            : Colors.grey,
                    fontFamily: AppFont.latoRegular),
              ),
            ),
          ],
        );
      }),
    );
  }
}
