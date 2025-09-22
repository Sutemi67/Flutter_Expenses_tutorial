import 'package:flutter/material.dart';

class ChartBar extends StatelessWidget {
  final String weekDat;
  final double spending;
  final double totalPctOfSpending;

  const ChartBar(
    this.weekDat,
    this.spending,
    this.totalPctOfSpending, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 20,
          child: FittedBox(child: Text('\$${spending.toStringAsFixed(2)}')),
        ),
        SizedBox(height: 4),
        SizedBox(
          height: 60,
          width: 10,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.grey),
                  color: Color.fromRGBO(220, 220, 220, 1),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              FractionallySizedBox(
                heightFactor: totalPctOfSpending,
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 4),
        Text(weekDat),
      ],
    );
  }
}
