import 'package:flutter/material.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class DashboardStat {
  final String label;
  final String value;
  final IconData? valueIcon;
  final String? subtitle;
  final Color? subtitleColor;
  final IconData? subtitleIcon;
  final Widget? trailing;

  const DashboardStat({
    required this.label,
    required this.value,
    this.valueIcon,
    this.subtitle,
    this.subtitleColor,
    this.subtitleIcon,
    this.trailing,
  });
}

class DashboardStatsCard extends StatelessWidget {
  final List<DashboardStat> stats;
  final double gap;

  const DashboardStatsCard({super.key, required this.stats, this.gap = 12})
    : assert(stats.length == 4, 'DashboardStatsGrid expects exactly 4 stats');

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 640) {
          return Row(
            children: [
              for (var index = 0; index < stats.length; index++) ...[
                if (index > 0) SizedBox(width: gap),
                Expanded(child: _StatCard(stat: stats[index])),
              ],
            ],
          );
        }

        return Column(
          children: [
            Row(
              children: [
                Expanded(child: _StatCard(stat: stats[0])),
                SizedBox(width: gap),
                Expanded(child: _StatCard(stat: stats[1])),
              ],
            ),
            SizedBox(height: gap),
            Row(
              children: [
                Expanded(child: _StatCard(stat: stats[2])),
                SizedBox(width: gap),
                Expanded(child: _StatCard(stat: stats[3])),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final DashboardStat stat;
  const _StatCard({required this.stat});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface2,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            stat.label,
            style: TextStyle(fontSize: 16, color: palette.textSecondary),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              if (stat.valueIcon != null) ...[
                Icon(stat.valueIcon, size: 18, color: palette.textPrimary),
                const SizedBox(width: 4),
              ],
              Text(
                stat.value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: palette.textPrimary,
                ),
              ),
              if (stat.trailing != null) ...[
                const SizedBox(width: 4),
                stat.trailing!,
              ],
            ],
          ),
          const SizedBox(height: 4),
          if (stat.subtitle != null)
            Row(
              children: [
                if (stat.subtitleIcon != null) ...[
                  Icon(
                    stat.subtitleIcon,
                    size: 16,
                    color: stat.subtitleColor ?? palette.textSecondary,
                  ),
                  const SizedBox(width: 2),
                ],
                Flexible(
                  child: Text(
                    stat.subtitle!,
                    style: TextStyle(
                      fontSize: 16,
                      color: stat.subtitleColor ?? palette.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
