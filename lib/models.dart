// ExpenseMate - data model and in-memory store.
// Author: Sachina Pathak (CIHE231641) | ICT205 Assessment 2
import 'package:flutter/material.dart';

/// One expense. In a full app this maps to a JSON object from a REST API.
class Expense {
  const Expense({required this.id, required this.title, required this.amount,
      required this.category, required this.date, required this.method});
  final String id, title, category, method;
  final double amount;
  final DateTime date;
}

const Map<String, IconData> categoryIcons = {
  'Food': Icons.restaurant,
  'Transport': Icons.directions_bus,
  'Bills': Icons.receipt_long,
  'Study': Icons.menu_book,
  'Fun': Icons.movie,
};
const List<String> paymentMethods = ['Cash', 'Card', 'Wallet'];

/// Holds all app state. Replace the lists below with a repository
/// (local database + REST API calls) when the backend is added.
class ExpenseStore extends ChangeNotifier {
  ExpenseStore() {
    final now = DateTime.now();
    // Keeps fictional demo dates inside the current month.
    DateTime day(int back) =>
        DateTime(now.year, now.month, back >= now.day ? 1 : now.day - back);
    _items.addAll([
      Expense(id: '1', title: 'Groceries', amount: 54.20, category: 'Food', date: day(0), method: 'Card'),
      Expense(id: '2', title: 'Bus pass', amount: 32.00, category: 'Transport', date: day(1), method: 'Wallet'),
      Expense(id: '3', title: 'Internet bill', amount: 45.00, category: 'Bills', date: day(2), method: 'Card'),
      Expense(id: '4', title: 'Textbook', amount: 60.00, category: 'Study', date: day(3), method: 'Card'),
      Expense(id: '5', title: 'Movie night', amount: 18.50, category: 'Fun', date: day(4), method: 'Cash'),
      Expense(id: '6', title: 'Lunch', amount: 12.80, category: 'Food', date: day(5), method: 'Cash'),
    ]);
  }

  final List<Expense> _items = [];
  double monthlyBudget = 800;
  final Map<String, double> categoryBudgets = {
    'Food': 250, 'Transport': 100, 'Bills': 150, 'Study': 150, 'Fun': 80,
  };
  bool hideAmounts = false;

  List<Expense> get items =>
      List.of(_items)..sort((a, b) => b.date.compareTo(a.date));

  double get totalSpent => _items.fold(0.0, (s, e) => s + e.amount);
  double spentIn(String category) => _items
      .where((e) => e.category == category)
      .fold(0.0, (s, e) => s + e.amount);

  void add(Expense e) { _items.add(e); notifyListeners(); }
  void remove(String id) { _items.removeWhere((e) => e.id == id); notifyListeners(); }
  void setBudget(double v) { monthlyBudget = v; notifyListeners(); }
  void setHideAmounts(bool v) { hideAmounts = v; notifyListeners(); }

  /// Formats money, or masks it when privacy mode is on.
  String money(double v) => hideAmounts ? '\$ ••••' : '\$${v.toStringAsFixed(2)}';
}

final ExpenseStore store = ExpenseStore();
