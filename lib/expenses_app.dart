import 'package:flutter/material.dart';
import 'models/expense.dart';

class ExpensesApp extends StatefulWidget {
  const ExpensesApp({super.key});

  @override
  State<ExpensesApp> createState() => ExpensesAppState();
}

class ExpensesAppState extends State<ExpensesApp> {
  final List<Expense> _registeredExpensesList = [
    Expense(
      title: 'Burger',
      amount: 5.0,
      date: DateTime.now(),
      category: Category.food,
    ),
    Expense(
      title: 'Taxii',
      amount: 15.45,
      date: DateTime.now(),
      category: Category.travel,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expenses App')),
      body: ListView.builder(
        itemCount: _registeredExpensesList.length,
        itemBuilder: (context, index) {
          final expense = _registeredExpensesList[index];
          return ListTile(
            title: Text(expense.title),
            subtitle: Text(
              '${expense.amount.toStringAsFixed(2)} • ${expense.category.name}',
            ),
            trailing: Text(
              '${expense.date.day}/${expense.date.month}/${expense.date.year}',
            ),
          );
        },
      ),
    );
  }
}
