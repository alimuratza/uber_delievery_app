import 'package:flutter/material.dart';
import '../../themes/app_theme.dart';
import '../../models/models.dart';

class DeliveryCard extends StatelessWidget {
  final DeliveryOrder order;
  final Color statusColor;
  final String statusLabel;

  const DeliveryCard({
    Key? key,
    required this.order,
    required this.statusColor,
    required this.statusLabel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.border),
      ),
      padding: const EdgeInsets.all(AppTheme.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order #${order.id}',
                      style: AppTheme.label,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      order.pickupAddress,
                      style: AppTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.lg,
                  vertical: AppTheme.md,
                ),
                child: Text(
                  statusLabel,
                  style: AppTheme.labelSmall.copyWith(
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: AppTheme.textLight,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${order.distance} km',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.textLight,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.attach_money,
                    size: 16,
                    color: AppTheme.accent,
                  ),
                  Text(
                    order.actualFare > 0
                        ? '${order.actualFare.toStringAsFixed(2)}'
                        : '${order.estimatedFare.toStringAsFixed(2)}',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              if (order.driverName != null)
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      size: 14,
                      color: const Color(0xFFFFA500),
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '${order.driverRating}',
                      style: AppTheme.bodySmall,
                    ),
                  ],
                ),
            ],
          ),
          if (order.driverName != null) ...[
            const SizedBox(height: AppTheme.lg),
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppTheme.border,
                    borderRadius:
                        BorderRadius.circular(AppTheme.radiusMd),
                    image: order.driverImage != null
                        ? DecorationImage(
                            image: NetworkImage(order.driverImage!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: order.driverImage == null
                      ? const Icon(Icons.person, size: 16)
                      : null,
                ),
                const SizedBox(width: AppTheme.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.driverName ?? 'No driver assigned',
                        style: AppTheme.labelSmall,
                      ),
                      Text(
                        order.vehicleType ?? 'Standard',
                        style: AppTheme.bodySmall.copyWith(
                          color: AppTheme.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.call,
                  color: AppTheme.accent,
                  size: 20,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
