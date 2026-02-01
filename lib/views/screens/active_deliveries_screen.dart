import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';
import '../../controllers/home_controller.dart';
import '../../routes/app_routes.dart';
import '../widgets/delivery_card.dart';

class ActiveDeliveriesScreen extends StatefulWidget {
  const ActiveDeliveriesScreen({Key? key}) : super(key: key);

  @override
  State<ActiveDeliveriesScreen> createState() => _ActiveDeliveriesScreenState();
}

class _ActiveDeliveriesScreenState extends State<ActiveDeliveriesScreen> {
  final HomeController controller = Get.find<HomeController>();
  String selectedTab = 'active';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text(
          'My Deliveries',
          style: AppTheme.h3,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Tabs
          Padding(
            padding: const EdgeInsets.all(AppTheme.lg),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTab = 'active';
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: selectedTab == 'active'
                                ? AppTheme.accent
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: AppTheme.lg,
                      ),
                      child: Center(
                        child: Text(
                          'Active',
                          style: AppTheme.label.copyWith(
                            color: selectedTab == 'active'
                                ? AppTheme.accent
                                : AppTheme.textLight,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTab = 'completed';
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: selectedTab == 'completed'
                                ? AppTheme.accent
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: AppTheme.lg,
                      ),
                      child: Center(
                        child: Text(
                          'Completed',
                          style: AppTheme.label.copyWith(
                            color: selectedTab == 'completed'
                                ? AppTheme.accent
                                : AppTheme.textLight,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTab = 'cancelled';
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: selectedTab == 'cancelled'
                                ? AppTheme.accent
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: AppTheme.lg,
                      ),
                      child: Center(
                        child: Text(
                          'Cancelled',
                          style: AppTheme.label.copyWith(
                            color: selectedTab == 'cancelled'
                                ? AppTheme.accent
                                : AppTheme.textLight,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Deliveries List
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.lg,
              ),
              child: Obx(() {
                final filteredOrders = controller.recentOrders.where((order) {
                  if (selectedTab == 'active') {
                    return order.status != 'delivered' &&
                        order.status != 'cancelled';
                  } else if (selectedTab == 'completed') {
                    return order.status == 'delivered';
                  } else {
                    return order.status == 'cancelled';
                  }
                }).toList();

                if (filteredOrders.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          selectedTab == 'active'
                              ? Icons.local_shipping
                              : selectedTab == 'completed'
                                  ? Icons.check_circle_outline
                                  : Icons.cancel_outlined,
                          size: 60,
                          color: AppTheme.textLighter,
                        ),
                        const SizedBox(height: AppTheme.lg),
                        Text(
                          'No ${selectedTab} deliveries',
                          style: AppTheme.h3,
                        ),
                        const SizedBox(height: AppTheme.md),
                        Text(
                          'Tap "+" to create a new delivery',
                          style: AppTheme.bodySmall.copyWith(
                            color: AppTheme.textLight,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: filteredOrders.length,
                  itemBuilder: (context, index) {
                    final order = filteredOrders[index];
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppTheme.lg,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Get.toNamed(
                            AppRoutes.deliveryTracking,
                            arguments: order,
                          );
                        },
                        child: DeliveryCard(
                          order: order,
                          statusColor:
                              controller.getStatusColor(order.status),
                          statusLabel:
                              controller.getStatusLabel(order.status),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
