import 'package:dressmaker/app/data/colors.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';


class OrderStatusChart extends StatelessWidget {
  final double completedPercent;
  final int completed;
  final int pending;

  const OrderStatusChart({
    super.key,
    required this.completedPercent,
    required this.completed,
    required this.pending,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              sections: [
                PieChartSectionData(
                  value: completedPercent * 100,
                  color: AppColors.completedPercent,
                  radius: 60,
                  title: '',
                ),
                PieChartSectionData(
                  value: (1 - completedPercent) * 100,
                  color: AppColors.pendingPercent,
                  radius: 60,
                  title: '',
                ),
              ],
              centerSpaceRadius: 50,
              sectionsSpace: 2,
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${(completedPercent * 100).toStringAsFixed(0)}%',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '$completed done / $pending pending',
                style: TextStyle(color: AppColors.textPrimary.withOpacity(0.7)),
              ),
            ],
          )
        ],
      ),
    );
  }
}
