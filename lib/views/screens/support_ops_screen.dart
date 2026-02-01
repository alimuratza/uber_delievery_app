import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class SupportOpsScreen extends StatelessWidget {
  const SupportOpsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(
          backgroundColor: AppTheme.surface,
          elevation: 0,
          title: Text('Support Ops', style: AppTheme.h3),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
          bottom: const TabBar(
            labelColor: AppTheme.primary,
            unselectedLabelColor: AppTheme.textLight,
            tabs: [
              Tab(text: 'Tickets'),
              Tab(text: 'QA'),
              Tab(text: 'SLA'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _TicketsTab(),
            _QaTab(),
            _SlaTab(),
          ],
        ),
      ),
    );
  }
}

class _TicketsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppTheme.lg),
      children: const [
        _FilterRow(),
        SizedBox(height: AppTheme.md),
        _SupportTile(title: 'Delay complaint', subtitle: 'Order #1029 • High'),
        _SupportTile(title: 'Payment dispute', subtitle: 'Invoice #5519'),
        _SupportTile(title: 'Driver feedback', subtitle: 'Rating dispute'),
      ],
    );
  }
}

class _QaTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppTheme.lg),
      children: const [
        _FilterRow(),
        SizedBox(height: AppTheme.md),
        _SupportTile(title: 'Photo verification', subtitle: '12 pending reviews'),
        _SupportTile(title: 'Package handling', subtitle: '3 escalations'),
        _SupportTile(title: 'Route compliance', subtitle: '98% pass rate'),
      ],
    );
  }
}

class _SlaTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppTheme.lg),
      children: const [
        _FilterRow(),
        SizedBox(height: AppTheme.md),
        _SupportTile(title: 'SLA compliance', subtitle: '96.2% (target 95%)'),
        _SupportTile(title: 'Escalations', subtitle: '4 open this week'),
        _SupportTile(title: 'Avg. response', subtitle: '11 min'),
      ],
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        _FilterChip(label: 'Open', color: AppTheme.info),
        SizedBox(width: AppTheme.md),
        _FilterChip(label: 'High', color: AppTheme.warning),
        SizedBox(width: AppTheme.md),
        _FilterChip(label: 'Resolved', color: AppTheme.success),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final Color color;

  const _FilterChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
      ),
      child: Text(label, style: AppTheme.labelSmall.copyWith(color: color)),
    );
  }
}

class _SupportTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SupportTile({required this.title, required this.subtitle});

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
              color: AppTheme.info.withOpacity(0.12),
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: const Icon(Icons.support_agent, color: AppTheme.info),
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
