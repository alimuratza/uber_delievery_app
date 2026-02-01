import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';
import '../../models/models.dart';
import '../../controllers/home_controller.dart';

class DeliveryTrackingScreen extends StatefulWidget {
  const DeliveryTrackingScreen({Key? key}) : super(key: key);

  @override
  State<DeliveryTrackingScreen> createState() =>
      _DeliveryTrackingScreenState();
}

class _DeliveryTrackingScreenState extends State<DeliveryTrackingScreen>
    with SingleTickerProviderStateMixin {
  late DeliveryOrder order;
  final HomeController controller = Get.find<HomeController>();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    order = Get.arguments ?? DeliveryOrder(
      id: 'demo',
      pickupAddress: 'Demo Pickup',
      dropoffAddress: 'Demo Dropoff',
      pickupCoordinates: '0,0',
      dropoffCoordinates: '0,0',
      distance: 5.0,
      estimatedFare: 10.0,
      createdAt: DateTime.now(),
    );
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text(
          'Order #${order.id}',
          style: AppTheme.h3,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Map Placeholder
            Container(
              height: 300,
              color: AppTheme.border,
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      Icons.map,
                      size: 80,
                      color: AppTheme.textLighter,
                    ),
                  ),
                  // Status Badge
                  Positioned(
                    top: AppTheme.lg,
                    right: AppTheme.lg,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius:
                            BorderRadius.circular(AppTheme.radiusMd),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.lg,
                        vertical: AppTheme.md,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color:
                                  controller.getStatusColor(order.status),
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          const SizedBox(width: AppTheme.md),
                          Text(
                            controller.getStatusLabel(order.status),
                            style: AppTheme.labelSmall.copyWith(
                              color: controller
                                  .getStatusColor(order.status),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(AppTheme.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Pickup & Dropoff
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius:
                          BorderRadius.circular(AppTheme.radiusMd),
                      border: Border.all(color: AppTheme.border),
                    ),
                    padding: const EdgeInsets.all(
                      AppTheme.lg,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppTheme.accent
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(
                                  AppTheme.radiusSm,
                                ),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.location_on_outlined,
                                  color: AppTheme.accent,
                                  size: 20,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppTheme.lg),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Pickup',
                                    style: AppTheme.labelSmall.copyWith(
                                      color: AppTheme.textLight,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    order.pickupAddress,
                                    style: AppTheme.body,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppTheme.lg),
                        Divider(
                          color: AppTheme.border,
                          height: 1,
                        ),
                        const SizedBox(height: AppTheme.lg),
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: const Color(0xFF0066FF)
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(
                                  AppTheme.radiusSm,
                                ),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.location_on,
                                  color: Color(0xFF0066FF),
                                  size: 20,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppTheme.lg),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Dropoff',
                                    style: AppTheme.labelSmall.copyWith(
                                      color: AppTheme.textLight,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    order.dropoffAddress,
                                    style: AppTheme.body,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppTheme.xl),

                  // Driver Info
                  if (order.driverName != null) ...[
                    Text(
                      'Driver Information',
                      style: AppTheme.label,
                    ),
                    const SizedBox(height: AppTheme.lg),
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius:
                            BorderRadius.circular(AppTheme.radiusMd),
                        border: Border.all(color: AppTheme.border),
                      ),
                      padding: const EdgeInsets.all(
                        AppTheme.lg,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                AppTheme.radiusMd,
                              ),
                              color: AppTheme.border,
                              image: order.driverImage != null
                                  ? DecorationImage(
                                      image: NetworkImage(
                                        order.driverImage!,
                                      ),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                            child: order.driverImage == null
                                ? const Icon(Icons.person, size: 30)
                                : null,
                          ),
                          const SizedBox(width: AppTheme.lg),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  order.driverName ?? 'Unassigned',
                                  style: AppTheme.label,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      size: 14,
                                      color:
                                          const Color(0xFFFFA500),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${order.driverRating} (32 trips)',
                                      style: AppTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor:
                                    AppTheme.accent,
                                child: const Icon(
                                  Icons.call,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 8),
                              CircleAvatar(
                                backgroundColor:
                                    const Color(0xFF0066FF),
                                child: const Icon(
                                  Icons.message,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppTheme.xl),
                  ],

                  // Details Tabs
                  TabBar(
                    controller: _tabController,
                    labelColor: AppTheme.accent,
                    unselectedLabelColor: AppTheme.textLight,
                    indicatorColor: AppTheme.accent,
                    tabs: const [
                      Tab(text: 'Details'),
                      Tab(text: 'Timeline'),
                    ],
                  ),

                  const SizedBox(height: AppTheme.lg),

                  SizedBox(
                    height: 300,
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        // Details Tab
                        Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            _DetailRow(
                              label: 'Distance',
                              value: '${order.distance} km',
                            ),
                            const SizedBox(height: AppTheme.lg),
                            _DetailRow(
                              label: 'Estimated Fare',
                              value:
                                  '\$${order.estimatedFare.toStringAsFixed(2)}',
                            ),
                            const SizedBox(height: AppTheme.lg),
                            _DetailRow(
                              label: 'Vehicle',
                              value: order.vehicleType ?? 'Not assigned',
                            ),
                            const SizedBox(height: AppTheme.lg),
                            _DetailRow(
                              label: 'Created',
                              value: order.createdAt.toString().split('.')[0],
                            ),
                          ],
                        ),

                        // Timeline Tab
                        Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            _TimelineItem(
                              title: 'Order Created',
                              time: order.createdAt
                                  .toString()
                                  .split('.')[0],
                              isCompleted: true,
                            ),
                            _TimelineItem(
                              title: 'Driver Accepted',
                              time: order.acceptedAt?.toString()
                                      .split('.')[0] ??
                                  'Pending',
                              isCompleted:
                                  order.acceptedAt != null,
                            ),
                            _TimelineItem(
                              title: 'In Transit',
                              time: order.status ==
                                      'in_transit'
                                  ? 'Now'
                                  : 'Pending',
                              isCompleted:
                                  order.status ==
                                      'in_transit' ||
                                      order.status ==
                                          'delivered',
                            ),
                            _TimelineItem(
                              title: 'Delivered',
                              time: order.deliveredAt
                                      ?.toString()
                                      .split('.')[0] ??
                                  'Pending',
                              isCompleted:
                                  order.deliveredAt !=
                                      null,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTheme.body.copyWith(
            color: AppTheme.textLight,
          ),
        ),
        Text(
          value,
          style: AppTheme.label,
        ),
      ],
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String title;
  final String time;
  final bool isCompleted;

  const _TimelineItem({
    required this.title,
    required this.time,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTheme.lg),
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? AppTheme.accent
                      : AppTheme.border,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: isCompleted
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 12,
                      )
                    : null,
              ),
              Container(
                width: 2,
                height: 40,
                color: AppTheme.border,
              ),
            ],
          ),
          const SizedBox(width: AppTheme.lg),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTheme.label,
              ),
              Text(
                time,
                style: AppTheme.bodySmall.copyWith(
                  color: AppTheme.textLight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
