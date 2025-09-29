import 'package:flutter/material.dart';
import 'package:flutter_expenses_tutorial/model/transaction.dart';
import 'package:flutter_expenses_tutorial/widgets/chart_bar.dart';
import 'package:intl/intl.dart';

class Chart extends StatelessWidget {
  final List<Transaction> recentTransactions;
  List<Map<String, Object>> get groupedTransactionsValues {
    return List.generate(7, (index) {
      final weekDay = DateTime.now().subtract(Duration(days: index));
      double totalSum = 0.0;
      for (var i = 0; i < recentTransactions.length; i++) {
        if (recentTransactions[i].date.day == weekDay.day &&
            recentTransactions[i].date.month == weekDay.month &&
            recentTransactions[i].date.year == weekDay.year) {
          totalSum += recentTransactions[i].amount;
        }
      }
      return {
        'day': DateFormat.E().format(weekDay).substring(0, 1),
        'amount': totalSum,
      };
    }).reversed.toList();
  }

  double get _maxSpending {
    return groupedTransactionsValues.fold(0.0, (sum, element) {
      return sum + (element['amount'] as double);
    });
  }

  const Chart(this.recentTransactions, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ...groupedTransactionsValues.map((data) {
              return Expanded(
                child: ChartBar(
                  data['day'] as String,
                  data['amount'] as double,
                  _maxSpending == 0.0
                      ? 0.0
                      : (data['amount'] as double) / _maxSpending,
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
