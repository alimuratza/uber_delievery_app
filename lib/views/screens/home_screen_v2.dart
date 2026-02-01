import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';
import '../../controllers/home_controller.dart';
import '../../routes/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = Get.put(HomeController());
  bool _sidebarOpen = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Row(
        children: [
          // Sidebar Navigation
          if (_sidebarOpen)
            Container(
              width: 250,
              color: AppTheme.secondary,
              child: Column(
                children: [
                  // Logo
                  Container(
                    padding: const EdgeInsets.all(AppTheme.lg),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppTheme.primary,
                            borderRadius:
                                BorderRadius.circular(AppTheme.radiusSm),
                          ),
                          child: const Icon(Icons.local_shipping,
                              color: Colors.white, size: 18),
                        ),
                        const SizedBox(width: AppTheme.md),
                        const Text(
                          'UberDeliver',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(
                    color: Color(0xFF3D3D3D),
                    height: 1,
                  ),
                  // Menu Items
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(vertical: AppTheme.sm),
                      children: [
                        _SidebarItem(
                          icon: Icons.dashboard,
                          label: 'Dashboard',
                          isActive: true,
                          onTap: () {},
                        ),
                        _SidebarItem(
                          icon: Icons.local_shipping,
                          label: 'Deliveries',
                          onTap: () =>
                              Get.toNamed(AppRoutes.activeDeliveries),
                        ),
                        _SidebarItem(
                          icon: Icons.location_on,
                          label: 'Tracking',
                          onTap: () =>
                              Get.toNamed(AppRoutes.deliveryTracking),
                        ),
                        _SidebarItem(
                          icon: Icons.account_balance_wallet,
                          label: 'Wallet',
                          onTap: () => Get.toNamed(AppRoutes.wallet),
                        ),
                        _SidebarItem(
                          icon: Icons.history,
                          label: 'History',
                          onTap: () =>
                              Get.toNamed(AppRoutes.deliveryHistory),
                        ),
                        const Divider(
                          color: Color(0xFF3D3D3D),
                          indent: 12,
                          endIndent: 12,
                        ),
                        _SidebarItem(
                          icon: Icons.settings,
                          label: 'Settings',
                          onTap: () => Get.toNamed(AppRoutes.settings),
                        ),
                        _SidebarItem(
                          icon: Icons.help_outline,
                          label: 'Support',
                          onTap: () =>
                              Get.toNamed(AppRoutes.supportCenter),
                        ),
                      ],
                    ),
                  ),
                  // User Profile
                  Container(
                    padding: const EdgeInsets.all(AppTheme.md),
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: Color(0xFF3D3D3D),
                        ),
                      ),
                    ),
                    child: GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.profile),
                      child: Obx(() {
                        final user = controller.currentUser.value;
                        return Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppTheme.primary,
                                borderRadius: BorderRadius.circular(
                                    AppTheme.radiusSm),
                                image: user?.profileImage != null
                                    ? DecorationImage(
                                        image: NetworkImage(
                                          user!.profileImage,
                                        ),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                              child: user?.profileImage == null
                                  ? const Icon(Icons.account_circle,
                                      color: Colors.white, size: 20)
                                  : null,
                            ),
                            const SizedBox(width: AppTheme.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user?.name ?? 'User',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    'View profile',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.6),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          // Main Content
          Expanded(
            child: Column(
              children: [
                // Top Bar
                Container(
                  color: AppTheme.surface,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.lg,
                    vertical: AppTheme.md,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: Icon(
                          _sidebarOpen
                              ? Icons.menu_open
                              : Icons.menu,
                          color: AppTheme.text,
                        ),
                        onPressed: () {
                          setState(() {
                            _sidebarOpen = !_sidebarOpen;
                          });
                        },
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.notifications_none,
                                color: AppTheme.text),
                            onPressed: () =>
                                Get.toNamed(AppRoutes.notifications),
                          ),
                          const SizedBox(width: AppTheme.sm),
                          GestureDetector(
                            onTap: () => Get.toNamed(AppRoutes.profile),
                            child: Obx(() {
                              final user = controller.currentUser.value;
                              return Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: AppTheme.primary,
                                  borderRadius: BorderRadius.circular(
                                      AppTheme.radiusSm),
                                  image: user?.profileImage != null
                                      ? DecorationImage(
                                          image: NetworkImage(
                                            user!.profileImage,
                                          ),
                                          fit: BoxFit.cover,
                                        )
                                      : null,
                                ),
                                child: user?.profileImage == null
                                    ? const Icon(Icons.account_circle,
                                        color: Colors.white, size: 18)
                                    : null,
                              );
                            }),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Content Area
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppTheme.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Page Title
                        Text(
                          'Dashboard',
                          style: AppTheme.h2,
                        ),
                        const SizedBox(height: AppTheme.md),
                        Obx(() {
                          return Text(
                            'Welcome back, ${controller.currentUser.value?.name ?? 'User'}',
                            style: AppTheme.body.copyWith(
                              color: AppTheme.textLight,
                            ),
                          );
                        }),
                        const SizedBox(height: AppTheme.xl),
                        // Stats Grid
                        GridView.count(
                          crossAxisCount:
                              MediaQuery.of(context).size.width > 1200
                                  ? 4
                                  : 2,
                          crossAxisSpacing: AppTheme.lg,
                          mainAxisSpacing: AppTheme.lg,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            _StatCard(
                              title: 'Active Orders',
                              value: '24',
                              icon: Icons.local_shipping,
                              color: AppTheme.primary,
                            ),
                            _StatCard(
                              title: 'Completed Today',
                              value: '18',
                              icon: Icons.check_circle,
                              color: AppTheme.success,
                            ),
                            _StatCard(
                              title: 'Total Earnings',
                              value: '\$2,450',
                              icon: Icons.account_balance_wallet,
                              color: AppTheme.warning,
                            ),
                            _StatCard(
                              title: 'Rating',
                              value: '4.8',
                              icon: Icons.star,
                              color: const Color(0xFFFFB800),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppTheme.xl),
                        // Quick Actions
                        Text(
                          'Quick Actions',
                          style: AppTheme.h3,
                        ),
                        const SizedBox(height: AppTheme.md),
                        Row(
                          children: [
                            Expanded(
                              child: _ActionButton(
                                icon: Icons.add_circle_outline,
                                label: 'New Delivery',
                                onTap: () =>
                                    Get.toNamed(AppRoutes.newDelivery),
                              ),
                            ),
                            const SizedBox(width: AppTheme.lg),
                            Expanded(
                              child: _ActionButton(
                                icon: Icons.location_on,
                                label: 'Track Order',
                                onTap: () =>
                                    Get.toNamed(AppRoutes.deliveryTracking),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppTheme.lg),
                        Row(
                          children: [
                            Expanded(
                              child: _ActionButton(
                                icon: Icons.account_balance_wallet,
                                label: 'View Wallet',
                                onTap: () =>
                                    Get.toNamed(AppRoutes.wallet),
                              ),
                            ),
                            const SizedBox(width: AppTheme.lg),
                            Expanded(
                              child: _ActionButton(
                                icon: Icons.settings,
                                label: 'Settings',
                                onTap: () =>
                                    Get.toNamed(AppRoutes.settings),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isActive ? AppTheme.primary : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.lg,
            vertical: AppTheme.md,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isActive ? Colors.white : Colors.white70,
                size: 18,
              ),
              const SizedBox(width: AppTheme.md),
              Text(
                label,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.white70,
                  fontSize: 13,
                  fontWeight: isActive
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(
          color: AppTheme.border,
        ),
        boxShadow: const [AppTheme.cardShadow],
      ),
      padding: const EdgeInsets.all(AppTheme.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: Icon(
              icon,
              color: color,
              size: 22,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: AppTheme.h3,
              ),
              const SizedBox(height: AppTheme.xs),
              Text(
                title,
                style: AppTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.primary,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.lg,
          vertical: AppTheme.lg,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: AppTheme.md),
            Text(
              label,
              style: AppTheme.label.copyWith(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
