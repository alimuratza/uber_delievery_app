import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';
import '../../controllers/home_controller.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({Key? key}) : super(key: key);

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final HomeController controller = Get.find<HomeController>();

  final List<Map<String, dynamic>> transactions = [
    {
      'title': 'Delivery Completed',
      'amount': '+12.50',
      'date': 'Today at 2:30 PM',
      'icon': Icons.local_shipping,
      'isIncome': true,
    },
    {
      'title': 'Withdrawal',
      'amount': '-50.00',
      'date': 'Yesterday at 10:00 AM',
      'icon': Icons.account_balance_wallet,
      'isIncome': false,
    },
    {
      'title': 'Delivery Completed',
      'amount': '+9.99',
      'date': '2 days ago',
      'icon': Icons.local_shipping,
      'isIncome': true,
    },
    {
      'title': 'Bonus Earned',
      'amount': '+25.00',
      'date': '3 days ago',
      'icon': Icons.card_giftcard,
      'isIncome': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text(
          'Wallet',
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
            // Balance Card
            Padding(
              padding: const EdgeInsets.all(AppTheme.lg),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.success,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                ),
                padding: const EdgeInsets.all(AppTheme.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Balance',
                      style: AppTheme.body.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: AppTheme.lg),
                    Obx(() {
                      return Text(
                        '\$${controller.walletBalance.value.toStringAsFixed(2)}',
                        style: AppTheme.h1.copyWith(
                          color: Colors.white,
                        ),
                      );
                    }),
                    const SizedBox(height: AppTheme.xl),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Get.snackbar(
                                'Add Money',
                                'Add money feature coming soon',
                                backgroundColor: AppTheme.accent,
                                colorText: AppTheme.primary,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                vertical: AppTheme.lg,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppTheme.radiusMd,
                                ),
                              ),
                            ),
                            child: Text(
                              'Add Money',
                              style: AppTheme.label.copyWith(
                                color: AppTheme.accent,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppTheme.lg),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Get.snackbar(
                                'Withdraw',
                                'Withdrawal feature coming soon',
                                backgroundColor: AppTheme.accent,
                                colorText: AppTheme.primary,
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Colors.white,
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: AppTheme.lg,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppTheme.radiusMd,
                                ),
                              ),
                            ),
                            child: Text(
                              'Withdraw',
                              style: AppTheme.label.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Stats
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'This Month',
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.textLight,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '+\$345.50',
                            style: AppTheme.h3.copyWith(
                              color: AppTheme.accent,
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pending',
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.textLight,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '\$0.00',
                            style: AppTheme.h3,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTheme.xl),

            // Transactions
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.lg,
              ),
              child: Text(
                'Recent Transactions',
                style: AppTheme.h3,
              ),
            ),

            const SizedBox(height: AppTheme.lg),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.lg,
                    vertical: AppTheme.md,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          color: (transaction['isIncome']
                                  ? AppTheme.accent
                                  : const Color(0xFFFF4444))
                              .withOpacity(0.1),
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusMd),
                        ),
                        child: Center(
                          child: Icon(
                            transaction['icon'],
                            color: transaction['isIncome']
                                ? AppTheme.accent
                                : const Color(0xFFFF4444),
                            size: 24,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppTheme.lg),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              transaction['title'],
                              style: AppTheme.label,
                            ),
                            Text(
                              transaction['date'],
                              style: AppTheme.bodySmall.copyWith(
                                color: AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        transaction['amount'],
                        style: AppTheme.label.copyWith(
                          color: transaction['isIncome']
                              ? AppTheme.accent
                              : const Color(0xFFFF4444),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: AppTheme.xl),
          ],
        ),
      ),
    );
  }
}
