import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';
import '../../controllers/home_controller.dart';
import '../../routes/app_routes.dart';
import '../../views/widgets/delivery_card.dart';
import '../../views/widgets/stat_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      drawer: _HomeDrawer(
        onNavigate: (route) => Get.toNamed(route),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(AppTheme.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Obx(() {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome Back',
                                style: AppTheme.bodySmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                controller.currentUser.value?.name ??
                                    'Loading...',
                                style: AppTheme.h3,
                              ),
                            ],
                          );
                        }),
                        GestureDetector(
                          onTap: () => Get.toNamed(AppRoutes.profile),
                          child: Obx(() {
                            return Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: AppTheme.border,
                                borderRadius:
                                    BorderRadius.circular(AppTheme.radiusMd),
                                image: controller.currentUser.value?.profileImage !=
                                        null
                                    ? DecorationImage(
                                        image: NetworkImage(
                                          controller.currentUser.value!
                                              .profileImage,
                                        ),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                              child:
                                  controller.currentUser.value?.profileImage ==
                                          null
                                      ? const Icon(
                                          Icons.account_circle,
                                          size: 30,
                                        )
                                      : null,
                            );
                          }),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.lg),
                    // Quick Actions
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => Get.toNamed(AppRoutes.newDelivery),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppTheme.accent,
                                borderRadius:
                                    BorderRadius.circular(AppTheme.radiusMd),
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: AppTheme.lg,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.add_circle_outline,
                                    color: AppTheme.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'New Delivery',
                                    style: AppTheme.label.copyWith(
                                      color: AppTheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppTheme.lg),
                        Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                Get.toNamed(AppRoutes.activeDeliveries),
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppTheme.surface,
                                borderRadius:
                                    BorderRadius.circular(AppTheme.radiusMd),
                                border: Border.all(
                                  color: AppTheme.border,
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: AppTheme.lg,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.local_shipping,
                                    color: AppTheme.textLight,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Track',
                                    style: AppTheme.label.copyWith(
                                      color: AppTheme.textLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Stats Section
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Stats',
                      style: AppTheme.h3,
                    ),
                    const SizedBox(height: AppTheme.lg),
                    Row(
                      children: [
                        Expanded(
                          child: Obx(() {
                            return StatCard(
                              title: 'Wallet',
                              value:
                                  '\$${controller.walletBalance.value.toStringAsFixed(2)}',
                              icon: Icons.account_balance_wallet,
                              onTap: () =>
                                  Get.toNamed(AppRoutes.wallet),
                            );
                          }),
                        ),
                        const SizedBox(width: AppTheme.lg),
                        Expanded(
                          child: Obx(() {
                            return StatCard(
                              title: 'Deliveries',
                              value: '${controller.totalDeliveries.value}',
                              icon: Icons.local_shipping,
                              onTap: () =>
                                  Get.toNamed(AppRoutes.activeDeliveries),
                            );
                          }),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.lg),
                    Row(
                      children: [
                        Expanded(
                          child: Obx(() {
                            return StatCard(
                              title: 'Rating',
                              value:
                                  '${controller.averageRating.value.toStringAsFixed(1)} ⭐',
                              icon: Icons.star,
                              onTap: () =>
                                  Get.toNamed(AppRoutes.profile),
                            );
                          }),
                        ),
                        const SizedBox(width: AppTheme.lg),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius:
                                  BorderRadius.circular(AppTheme.radiusMd),
                              border: Border.all(
                                color: AppTheme.border,
                              ),
                            ),
                            padding: const EdgeInsets.all(
                              AppTheme.lg,
                            ),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0066FF)
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(
                                      AppTheme.radiusSm,
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(
                                    AppTheme.md,
                                  ),
                                  child: const Icon(
                                    Icons.notifications,
                                    color: Color(0xFF0066FF),
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(
                                  height: AppTheme.md,
                                ),
                                Text(
                                  'Help',
                                  style: AppTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppTheme.xl),

              // Management Hub
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Management Hub', style: AppTheme.h3),
                    const SizedBox(height: AppTheme.md),
                    Text(
                      'Everything you need to run deliveries like a pro.',
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textLight,
                      ),
                    ),
                    const SizedBox(height: AppTheme.lg),
                    Wrap(
                      spacing: AppTheme.lg,
                      runSpacing: AppTheme.lg,
                      children: [
                        _HubTile(
                          icon: Icons.event_available,
                          label: 'Schedule',
                          color: const Color(0xFF0066FF),
                          onTap: () =>
                              Get.toNamed(AppRoutes.scheduleDelivery),
                        ),
                        _HubTile(
                          icon: Icons.history,
                          label: 'History',
                          color: const Color(0xFF9B59B6),
                          onTap: () =>
                              Get.toNamed(AppRoutes.deliveryHistory),
                        ),
                        _HubTile(
                          icon: Icons.local_offer,
                          label: 'Coupons',
                          color: const Color(0xFF00A86B),
                          onTap: () => Get.toNamed(AppRoutes.coupons),
                        ),
                        _HubTile(
                          icon: Icons.notifications,
                          label: 'Alerts',
                          color: const Color(0xFFFFA500),
                          onTap: () =>
                              Get.toNamed(AppRoutes.notifications),
                        ),
                        _HubTile(
                          icon: Icons.location_on_outlined,
                          label: 'Addresses',
                          color: const Color(0xFF1E88E5),
                          onTap: () => Get.toNamed(AppRoutes.addresses),
                        ),
                        _HubTile(
                          icon: Icons.headset_mic_outlined,
                          label: 'Support',
                          color: const Color(0xFF2E7D32),
                          onTap: () =>
                              Get.toNamed(AppRoutes.supportCenter),
                        ),
                        _HubTile(
                          icon: Icons.analytics_outlined,
                          label: 'Analytics',
                          color: const Color(0xFF5C6BC0),
                          onTap: () => Get.toNamed(AppRoutes.analytics),
                        ),
                        _HubTile(
                          icon: Icons.payments_outlined,
                          label: 'Earnings',
                          color: const Color(0xFF00897B),
                          onTap: () => Get.toNamed(AppRoutes.earnings),
                        ),
                        _HubTile(
                          icon: Icons.settings_suggest_outlined,
                          label: 'Operations',
                          color: const Color(0xFF8E24AA),
                          onTap: () => Get.toNamed(AppRoutes.operations),
                        ),
                        _HubTile(
                          icon: Icons.groups_outlined,
                          label: 'Team',
                          color: const Color(0xFF3949AB),
                          onTap: () => Get.toNamed(AppRoutes.team),
                        ),
                        _HubTile(
                          icon: Icons.dashboard_customize_outlined,
                          label: 'Admin',
                          color: const Color(0xFF263238),
                          onTap: () =>
                              Get.toNamed(AppRoutes.adminDashboard),
                        ),
                        _HubTile(
                          icon: Icons.table_chart_outlined,
                          label: 'Ops Table',
                          color: const Color(0xFF455A64),
                          onTap: () =>
                              Get.toNamed(AppRoutes.operationsTable),
                        ),
                        _HubTile(
                          icon: Icons.account_balance_outlined,
                          label: 'Finance',
                          color: const Color(0xFF00695C),
                          onTap: () => Get.toNamed(AppRoutes.finance),
                        ),
                        _HubTile(
                          icon: Icons.support_agent,
                          label: 'Support Ops',
                          color: const Color(0xFF5D4037),
                          onTap: () => Get.toNamed(AppRoutes.supportOps),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppTheme.xl),

              // Insights strip
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.lg,
                ),
                child: Container(
                  padding: const EdgeInsets.all(AppTheme.lg),
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Insights',
                              style: AppTheme.labelSmall
                                  .copyWith(color: Colors.white70),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Peak demand today 12–2 PM',
                              style: AppTheme.label
                                  .copyWith(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => Get.toNamed(AppRoutes.analytics),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppTheme.primary,
                        ),
                        child: const Text('View'),
                      )
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppTheme.xl),

              // Recent Deliveries
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.lg,
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Deliveries',
                      style: AppTheme.h3,
                    ),
                    GestureDetector(
                      onTap: () =>
                          Get.toNamed(AppRoutes.activeDeliveries),
                      child: Text(
                        'View All',
                        style: AppTheme.labelSmall.copyWith(
                          color: AppTheme.accent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppTheme.lg),

              // Deliveries List
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.lg,
                ),
                child: Obx(() {
                  if (controller.recentOrders.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppTheme.xl,
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.local_shipping,
                              size: 60,
                              color: AppTheme.textLighter,
                            ),
                            const SizedBox(
                              height: AppTheme.lg,
                            ),
                            Text(
                              'No deliveries yet',
                              style: AppTheme.bodySmall.copyWith(
                                color: AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemCount: controller.recentOrders.length,
                    itemBuilder: (context, index) {
                      final order =
                          controller.recentOrders[index];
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
                                controller
                                    .getStatusColor(order.status),
                            statusLabel:
                                controller
                                    .getStatusLabel(order.status),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),

              const SizedBox(height: AppTheme.xl),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppTheme.surface,
        selectedItemColor: AppTheme.accent,
        unselectedItemColor: AppTheme.textLighter,
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              break;
            case 1:
              Get.toNamed(AppRoutes.newDelivery);
              break;
            case 2:
              Get.toNamed(AppRoutes.activeDeliveries);
              break;
            case 3:
              Get.toNamed(AppRoutes.wallet);
              break;
            case 4:
              Get.toNamed(AppRoutes.profile);
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'New',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Wallet',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _HubTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _HubTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(AppTheme.lg),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          border: Border.all(color: AppTheme.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: AppTheme.md),
            Text(label, style: AppTheme.label),
            const SizedBox(height: 4),
            Text(
              'Open',
              style: AppTheme.bodySmall.copyWith(
                color: AppTheme.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeDrawer extends StatelessWidget {
  final void Function(String route) onNavigate;

  const _HomeDrawer({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.lg),
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.lg),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                border: Border.all(color: AppTheme.border),
              ),
              child: Row(
                children: [
                  const CircleAvatar(child: Icon(Icons.account_circle)),
                  const SizedBox(width: AppTheme.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Operations Admin', style: AppTheme.label),
                        const SizedBox(height: 4),
                        Text('admin@uberdeliver.com', style: AppTheme.bodySmall),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: AppTheme.xl),
            Text('Dashboard', style: AppTheme.label),
            const SizedBox(height: AppTheme.md),
            _DrawerTile(
              icon: Icons.analytics_outlined,
              label: 'Analytics',
              onTap: () => onNavigate(AppRoutes.analytics),
            ),
            _DrawerTile(
              icon: Icons.payments_outlined,
              label: 'Earnings',
              onTap: () => onNavigate(AppRoutes.earnings),
            ),
            _DrawerTile(
              icon: Icons.settings_suggest_outlined,
              label: 'Operations',
              onTap: () => onNavigate(AppRoutes.operations),
            ),
            _DrawerTile(
              icon: Icons.groups_outlined,
              label: 'Team & Roles',
              onTap: () => onNavigate(AppRoutes.team),
            ),
            _DrawerTile(
              icon: Icons.dashboard_customize_outlined,
              label: 'Admin Dashboard',
              onTap: () => onNavigate(AppRoutes.adminDashboard),
            ),
            _DrawerTile(
              icon: Icons.account_balance_outlined,
              label: 'Finance',
              onTap: () => onNavigate(AppRoutes.finance),
            ),
            _DrawerTile(
              icon: Icons.table_chart_outlined,
              label: 'Operations Table',
              onTap: () => onNavigate(AppRoutes.operationsTable),
            ),
            _DrawerTile(
              icon: Icons.support_agent,
              label: 'Support Ops',
              onTap: () => onNavigate(AppRoutes.supportOps),
            ),
            const SizedBox(height: AppTheme.xl),
            Text('Account', style: AppTheme.label),
            const SizedBox(height: AppTheme.md),
            _DrawerTile(
              icon: Icons.account_circle_outlined,
              label: 'Profile',
              onTap: () => onNavigate(AppRoutes.profile),
            ),
            _DrawerTile(
              icon: Icons.wallet_outlined,
              label: 'Wallet',
              onTap: () => onNavigate(AppRoutes.wallet),
            ),
            _DrawerTile(
              icon: Icons.settings_outlined,
              label: 'Settings',
              onTap: () => onNavigate(AppRoutes.settings),
            ),
            _DrawerTile(
              icon: Icons.headset_mic_outlined,
              label: 'Support',
              onTap: () => onNavigate(AppRoutes.supportCenter),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppTheme.textLight),
      title: Text(label, style: AppTheme.body),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
