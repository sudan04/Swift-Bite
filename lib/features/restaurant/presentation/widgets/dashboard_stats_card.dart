import 'package:flutter/material.dart';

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

  const DashboardStatsCard({
    super.key,
    required this.stats,
    this.gap = 12,
  }) : assert(stats.length == 4, 'DashboardStatsGrid expects exactly 4 stats');

  @override
  Widget build(BuildContext context) {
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
  }
}

class _StatCard extends StatelessWidget {
  final DashboardStat stat;
  const _StatCard({required this.stat});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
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
            style: TextStyle(fontSize: 16, color: Colors.grey.shade500),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              if (stat.valueIcon != null) ...[
                Icon(stat.valueIcon, size: 18, color: Colors.black87),
                const SizedBox(width: 4),
              ],
              Text(
                stat.value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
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
                  Icon(stat.subtitleIcon, size: 16, color: stat.subtitleColor ?? Colors.grey),
                  const SizedBox(width: 2),
                ],
                Flexible(
                  child: Text(
                    stat.subtitle!,
                    style: TextStyle(
                      fontSize: 16,
                      color: stat.subtitleColor ?? Colors.grey.shade500,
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