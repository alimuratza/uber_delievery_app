import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../themes/app_theme.dart';

class OperationsTableScreen extends StatelessWidget {
  const OperationsTableScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        title: Text('Operations Table', style: AppTheme.h3),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.download_outlined)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.lg),
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(AppTheme.lg),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search orders, drivers, routes',
                              prefixIcon: const Icon(Icons.search),
                              filled: true,
                              fillColor: AppTheme.background,
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(AppTheme.radiusMd),
                                borderSide:
                                    BorderSide(color: AppTheme.border),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppTheme.lg),
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.filter_list),
                          label: const Text('Filters'),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.md),
                    Row(
                      children: const [
                        _StatusChip(label: 'Active', color: AppTheme.info),
                        SizedBox(width: AppTheme.md),
                        _StatusChip(label: 'Delayed', color: AppTheme.warning),
                        SizedBox(width: AppTheme.md),
                        _StatusChip(label: 'Delivered', color: AppTheme.success),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.lg),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  border: Border.all(color: AppTheme.border),
                ),
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Order')),
                    DataColumn(label: Text('Status')),
                    DataColumn(label: Text('ETA')),
                    DataColumn(label: Text('Driver')),
                  ],
                  rows: const [
                    DataRow(cells: [
                      DataCell(Text('#1042')),
                      DataCell(Text('In transit')),
                      DataCell(Text('18 min')),
                      DataCell(Text('Alex R.')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('#1043')),
                      DataCell(Text('Pickup')),
                      DataCell(Text('26 min')),
                      DataCell(Text('Maya L.')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('#1044')),
                      DataCell(Text('Delivered')),
                      DataCell(Text('0 min')),
                      DataCell(Text('Chen K.')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('#1045')),
                      DataCell(Text('Delayed')),
                      DataCell(Text('35 min')),
                      DataCell(Text('Kylie W.')),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusChip({required this.label, required this.color});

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
