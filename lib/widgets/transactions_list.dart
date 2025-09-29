import 'package:flutter/material.dart';
import 'package:flutter_expenses_tutorial/model/transaction.dart';
import 'package:intl/intl.dart';

class TransactionList extends StatelessWidget {
  final List<Transaction> userTransactions;
  final Function removeTx;
  const TransactionList(this.userTransactions, this.removeTx, {super.key});

  @override
  Widget build(BuildContext context) {
    return userTransactions.isEmpty
        ? Column(
            children: [
              const Text('No transactions yet!'),
              Image.asset('assets/images/new.jpg', fit: BoxFit.cover),
            ],
          )
        : ListView.builder(
            itemCount: userTransactions.length,
            itemBuilder: (context, index) => Card(
              elevation: 2,
              margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: ListTile(
                leading: CircleAvatar(
                  child: Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: FittedBox(
                      child: Text('\$${userTransactions[index].amount}'),
                    ),
                  ),
                ),
                title: Text(userTransactions[index].title),
                subtitle: Text(
                  DateFormat.yMMMd().format(userTransactions[index].date),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  color: Theme.of(context).hintColor,
                  onPressed: () => removeTx(userTransactions[index].id),
                ),
              ),
            ),
          );
  }
}
