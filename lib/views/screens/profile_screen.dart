import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';
import '../../controllers/home_controller.dart';
import '../../routes/app_routes.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text(
          'Profile',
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
            // Profile Header
            Padding(
              padding: const EdgeInsets.all(AppTheme.lg),
              child: Obx(() {
                return Row(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppTheme.border,
                        borderRadius:
                            BorderRadius.circular(AppTheme.radiusMd),
                        image: controller
                                .currentUser.value?.profileImage !=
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
                      child: controller
                              .currentUser.value?.profileImage ==
                          null
                          ? const Icon(
                              Icons.account_circle,
                              size: 40,
                            )
                          : null,
                    ),
                    const SizedBox(width: AppTheme.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.currentUser.value?.name ??
                                'User',
                            style: AppTheme.h3,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            controller.currentUser.value?.email ??
                                'user@example.com',
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.textLight,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 16,
                                color: const Color(0xFFFFA500),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${controller.averageRating.value}',
                                style: AppTheme.labelSmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Get.snackbar(
                          'Edit Profile',
                          'Edit profile feature coming soon',
                          backgroundColor: AppTheme.accent,
                          colorText: AppTheme.primary,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accent,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppTheme.lg,
                          vertical: AppTheme.md,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppTheme.radiusSm,
                          ),
                        ),
                      ),
                      child: Text(
                        'Edit',
                        style: AppTheme.labelSmall.copyWith(
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),

            const SizedBox(height: AppTheme.lg),

            // Stats Section
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.lg,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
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
                          Obx(() {
                            return Text(
                              '${controller.totalDeliveries.value}',
                              style: AppTheme.h2,
                            );
                          }),
                          const SizedBox(height: 4),
                          Text(
                            'Completed',
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.textLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTheme.lg),
                  Expanded(
                    child: Container(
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
                          Obx(() {
                            return Text(
                              '${controller.averageRating.value}',
                              style: AppTheme.h2.copyWith(
                                color: const Color(0xFFFFA500),
                              ),
                            );
                          }),
                          const SizedBox(height: 4),
                          Text(
                            'Rating',
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.textLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTheme.lg),
                  Expanded(
                    child: Container(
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
                          Text(
                            '98%',
                            style: AppTheme.h2.copyWith(
                              color: AppTheme.accent,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'On-Time',
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.textLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTheme.xl),

            // Menu Items
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.lg,
              ),
              child: Text(
                'Account',
                style: AppTheme.label,
              ),
            ),

            const SizedBox(height: AppTheme.lg),

            _MenuItemTile(
              icon: Icons.location_on_outlined,
              title: 'Saved Addresses',
              onTap: () => Get.toNamed(AppRoutes.addresses),
            ),

            _MenuItemTile(
              icon: Icons.payment,
              title: 'Payment Methods',
              onTap: () => Get.toNamed(AppRoutes.paymentMethods),
            ),

            _MenuItemTile(
              icon: Icons.local_offer_outlined,
              title: 'Promotions & Offers',
              onTap: () => Get.toNamed(AppRoutes.coupons),
            ),

            _MenuItemTile(
              icon: Icons.history,
              title: 'Delivery History',
              onTap: () => Get.toNamed(AppRoutes.deliveryHistory),
            ),

            _MenuItemTile(
              icon: Icons.notifications_outlined,
              title: 'Notifications',
              onTap: () => Get.toNamed(AppRoutes.notifications),
            ),

            _MenuItemTile(
              icon: Icons.settings_outlined,
              title: 'Settings',
              onTap: () => Get.toNamed(AppRoutes.settings),
            ),

            _MenuItemTile(
              icon: Icons.groups_outlined,
              title: 'Team & Roles',
              onTap: () => Get.toNamed(AppRoutes.team),
            ),

            _MenuItemTile(
              icon: Icons.dashboard_customize_outlined,
              title: 'Admin Dashboard',
              onTap: () => Get.toNamed(AppRoutes.adminDashboard),
            ),

            _MenuItemTile(
              icon: Icons.account_balance_outlined,
              title: 'Finance',
              onTap: () => Get.toNamed(AppRoutes.finance),
            ),

            _MenuItemTile(
              icon: Icons.table_chart_outlined,
              title: 'Operations Table',
              onTap: () => Get.toNamed(AppRoutes.operationsTable),
            ),

            _MenuItemTile(
              icon: Icons.support_agent,
              title: 'Support Ops',
              onTap: () => Get.toNamed(AppRoutes.supportOps),
            ),

            const SizedBox(height: AppTheme.xl),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.lg,
              ),
              child: Text(
                'Support',
                style: AppTheme.label,
              ),
            ),

            const SizedBox(height: AppTheme.lg),

            _MenuItemTile(
              icon: Icons.help_outline,
              title: 'Help Center',
              onTap: () => Get.toNamed(AppRoutes.supportCenter),
            ),

            _MenuItemTile(
              icon: Icons.feedback_outlined,
              title: 'Send Feedback',
              onTap: () => Get.toNamed(AppRoutes.supportCenter),
            ),

            _MenuItemTile(
              icon: Icons.info_outline,
              title: 'About Us',
              onTap: () => Get.toNamed(AppRoutes.settings),
            ),

            const SizedBox(height: AppTheme.xl),

            // Logout Button
            Padding(
              padding: const EdgeInsets.all(AppTheme.lg),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Get.dialog(
                      AlertDialog(
                        title: Text(
                          'Logout',
                          style: AppTheme.h3,
                        ),
                        content: Text(
                          'Are you sure you want to logout?',
                          style: AppTheme.body,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Get.back(),
                            child: Text(
                              'Cancel',
                              style: AppTheme.label.copyWith(
                                color: AppTheme.textLight,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Get.offAllNamed(AppRoutes.splash);
                            },
                            child: Text(
                              'Logout',
                              style: AppTheme.label.copyWith(
                                color: const Color(0xFFFF4444),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: Color(0xFFFF4444),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: AppTheme.lg,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppTheme.radiusMd),
                    ),
                  ),
                  child: Text(
                    'Logout',
                    style: AppTheme.label.copyWith(
                      color: const Color(0xFFFF4444),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppTheme.lg),
          ],
        ),
      ),
    );
  }
}

class _MenuItemTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _MenuItemTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppTheme.lg,
            vertical: AppTheme.md,
          ),
          child: GestureDetector(
            onTap: onTap,
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color:
                        AppTheme.accent.withOpacity(0.1),
                    borderRadius:
                        BorderRadius.circular(AppTheme.radiusSm),
                  ),
                  child: Center(
                    child: Icon(
                      icon,
                      color: AppTheme.accent,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: AppTheme.lg),
                Expanded(
                  child: Text(
                    title,
                    style: AppTheme.body,
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppTheme.textLighter,
                ),
              ],
            ),
          ),
        ),
        Divider(
          color: AppTheme.border,
          indent: 56,
        ),
      ],
    );
  }
}
