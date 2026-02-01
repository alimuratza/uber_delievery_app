import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class FinanceScreen extends StatelessWidget {
  const FinanceScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(
          backgroundColor: AppTheme.surface,
          elevation: 0,
          title: Text('Finance', style: AppTheme.h3),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
          bottom: const TabBar(
            labelColor: AppTheme.primary,
            unselectedLabelColor: AppTheme.textLight,
            tabs: [
              Tab(text: 'Overview'),
              Tab(text: 'Payouts'),
              Tab(text: 'Invoices'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _OverviewTab(),
            _PayoutsTab(),
            _InvoicesTab(),
          ],
        ),
      ),
    );
  }
}

class _OverviewTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppTheme.lg),
      children: [
        Row(
          children: const [
            Expanded(
              child: _SummaryCard(title: 'Cashflow', value: '\$42.8K', trend: '+9%'),
            ),
            SizedBox(width: AppTheme.lg),
            Expanded(
              child: _SummaryCard(title: 'Expenses', value: '\$18.3K', trend: '-2%'),
            ),
          ],
        ),
        const SizedBox(height: AppTheme.lg),
        Container(
          padding: const EdgeInsets.all(AppTheme.xl),
          decoration: BoxDecoration(
            color: AppTheme.success,
            borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Monthly revenue',
                  style: AppTheme.labelSmall.copyWith(color: Colors.white70)),
              const SizedBox(height: 6),
              Text('\$82,420',
                  style: AppTheme.h2.copyWith(color: Colors.white)),
              const SizedBox(height: 8),
              Text('Up 14% from last month',
                  style: AppTheme.bodySmall.copyWith(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: AppTheme.xl),
        const _FinanceTile(label: 'Pending payouts', value: '\$12,430'),
        const _FinanceTile(label: 'Outstanding invoices', value: '\$3,250'),
        const _FinanceTile(label: 'Disputes', value: '\$540'),
      ],
    );
  }
}

class _PayoutsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppTheme.lg),
      children: const [
        _FinanceTile(label: 'Payout #9801', value: '\$1,250'),
        _FinanceTile(label: 'Payout #9800', value: '\$980'),
        _FinanceTile(label: 'Payout #9799', value: '\$1,120'),
      ],
    );
  }
}

class _InvoicesTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppTheme.lg),
      children: const [
        _FinanceTile(label: 'Invoice #5521', value: '\$420'),
        _FinanceTile(label: 'Invoice #5520', value: '\$1,180'),
        _FinanceTile(label: 'Invoice #5519', value: '\$760'),
      ],
    );
  }
}

class _FinanceTile extends StatelessWidget {
  final String label;
  final String value;

  const _FinanceTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppTheme.md),
      padding: const EdgeInsets.all(AppTheme.lg),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppTheme.bodySmall)),
          Text(value, style: AppTheme.label),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String trend;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.trend,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = trend.startsWith('+');
    final trendColor = isPositive ? AppTheme.success : AppTheme.warning;

    return Container(
      padding: const EdgeInsets.all(AppTheme.lg),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTheme.bodySmall),
          const SizedBox(height: 6),
          Text(value, style: AppTheme.h3),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                isPositive ? Icons.trending_up : Icons.trending_down,
                size: 16,
                color: trendColor,
              ),
              const SizedBox(width: 4),
              Text(trend, style: AppTheme.labelSmall.copyWith(color: trendColor)),
            ],
          )
        ],
      ),
    );
  }
}
