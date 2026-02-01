import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text('Admin Dashboard', style: AppTheme.h3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.tune)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeroCard(),
            const SizedBox(height: AppTheme.lg),
            _TrendRow(),
            const SizedBox(height: AppTheme.xl),
            Text('Weekly volume', style: AppTheme.label),
            const SizedBox(height: AppTheme.md),
            _MiniBarChart(),
            const SizedBox(height: AppTheme.xl),
            Text('Quick metrics', style: AppTheme.label),
            const SizedBox(height: AppTheme.md),
            Wrap(
              spacing: AppTheme.lg,
              runSpacing: AppTheme.lg,
              children: const [
                _MetricCard(title: 'On-time', value: '96%'),
                _MetricCard(title: 'Active orders', value: '148'),
                _MetricCard(title: 'Avg. ETA', value: '42 min'),
                _MetricCard(title: 'CSAT', value: '4.8/5'),
              ],
            ),
            const SizedBox(height: AppTheme.xl),
            Text('Today\'s alerts', style: AppTheme.label),
            const SizedBox(height: AppTheme.md),
            const _AlertTile(
              title: 'Driver delay on Route #23',
              subtitle: 'ETA +12 min • Notify customer',
            ),
            const _AlertTile(
              title: 'Fleet capacity at 92%',
              subtitle: 'Add 2 extra drivers for evening peak',
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.xl),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Operations health',
              style: AppTheme.labelSmall.copyWith(color: Colors.white70)),
          const SizedBox(height: 6),
          Text('All systems stable',
              style: AppTheme.h2.copyWith(color: Colors.white)),
          const SizedBox(height: AppTheme.md),
          Row(
            children: [
              _HeroChip(label: 'Active zones: 18'),
              const SizedBox(width: AppTheme.md),
              _HeroChip(label: 'Fleet: 96% ready'),
            ],
          )
        ],
      ),
    );
  }
}

class _HeroChip extends StatelessWidget {
  final String label;

  const _HeroChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
      ),
      child: Text(label,
          style: AppTheme.labelSmall.copyWith(color: Colors.white)),
    );
  }
}

class _MiniBarChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bars = [
      0.6,
      0.8,
      0.7,
      0.9,
      0.5,
      0.75,
      0.85,
    ];

    return Container(
      padding: const EdgeInsets.all(AppTheme.lg),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(bars.length, (index) {
          final height = 120 * bars[index];
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Container(
                height: height,
                decoration: BoxDecoration(
                  color: AppTheme.accent.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;

  const _MetricCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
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
        ],
      ),
    );
  }
}

class _TrendRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppTheme.lg,
      runSpacing: AppTheme.lg,
      children: const [
        _TrendCard(title: 'Revenue', value: '\$82.4K', trend: '+14%'),
        _TrendCard(title: 'New users', value: '1,024', trend: '+8%'),
        _TrendCard(title: 'Avg. ETA', value: '41 min', trend: '-3%'),
      ],
    );
  }
}

class _TrendCard extends StatelessWidget {
  final String title;
  final String value;
  final String trend;

  const _TrendCard({
    required this.title,
    required this.value,
    required this.trend,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = trend.startsWith('+');
    final trendColor = isPositive ? AppTheme.success : AppTheme.warning;

    return Container(
      width: 170,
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

class _AlertTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const _AlertTile({required this.title, required this.subtitle});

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
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppTheme.warning.withOpacity(0.15),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: const Icon(Icons.warning_amber, color: AppTheme.warning),
          ),
          const SizedBox(width: AppTheme.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTheme.label),
                const SizedBox(height: 4),
                Text(subtitle, style: AppTheme.bodySmall),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppTheme.textLighter),
        ],
      ),
    );
  }
}
