import 'package:flutter/material.dart';

import '../../../../core/utils/font_constraints.dart';
import '../../data/models/order.dart';

class SectionHeader extends StatelessWidget {
  final OrderStatus status;
  final bool isExpanded;
  final int count;
  final VoidCallback onTap;

  const SectionHeader({
    super.key,
    required this.status,
    required this.isExpanded,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 6,
              backgroundColor: status.color,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '${status.label} ($count)',
                style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w600,
                    fontFamily: AppFont.latoSemiBold),
              ),
            ),
            AnimatedRotation(
              turns: isExpanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 250),
              child: const Icon(
                Icons.keyboard_arrow_down,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
