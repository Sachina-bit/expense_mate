// ExpenseMate - personal expense tracker (UI/UX prototype).
// Student: Sachina Pathak | ID: CIHE231641 | ICT205 Assessment 2
import 'package:flutter/material.dart';
import 'screens/about.dart';
import 'screens/add_expense.dart';
import 'screens/budget.dart';
import 'screens/dashboard.dart';
import 'screens/transactions.dart';

void main() => runApp(const ExpenseMateApp());

/// One theme builder gives light and dark modes the same design system.
ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0B6E6E), brightness: brightness);
  const minButton = Size(64, 48); // 48dp = touch-friendly
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(minimumSize: minButton)),
    outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(minimumSize: minButton)),
    inputDecorationTheme:
        const InputDecorationTheme(border: OutlineInputBorder()),
  );
}

class ExpenseMateApp extends StatelessWidget {
  const ExpenseMateApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'ExpenseMate',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        routes: {
          '/': (_) => const HomeShell(),
          '/add': (_) => const AddExpenseScreen(),
          '/about': (_) => const AboutScreen(),
        },
      );
}

/// Bottom NavigationBar on phones, NavigationRail on wide screens.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  static const _titles = ['Dashboard', 'Transactions', 'Budget'];
  static const _icons = [Icons.dashboard_outlined, Icons.receipt_long_outlined, Icons.savings_outlined];
  static const _selected = [Icons.dashboard, Icons.receipt_long, Icons.savings];

  Future<void> _openAdd() async {
    final saved = await Navigator.pushNamed(context, '/add');
    if (saved == true && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Expense saved')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 720;
    final body = IndexedStack(index: _index, children: [
      DashboardScreen(onSeeAll: () => setState(() => _index = 1)),
      const TransactionsScreen(),
      const BudgetScreen(),
    ]);
    void select(int i) => setState(() => _index = i);

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_index]),
        actions: [
          IconButton(
              tooltip: 'Privacy and about',
              icon: const Icon(Icons.shield_outlined),
              onPressed: () => Navigator.pushNamed(context, '/about')),
        ],
      ),
      body: wide
          ? Row(children: [
              NavigationRail(
                selectedIndex: _index,
                onDestinationSelected: select,
                labelType: NavigationRailLabelType.all,
                destinations: [
                  for (var i = 0; i < 3; i++)
                    NavigationRailDestination(
                        icon: Icon(_icons[i]),
                        selectedIcon: Icon(_selected[i]),
                        label: Text(_titles[i])),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: body),
            ])
          : body,
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: select,
              destinations: [
                for (var i = 0; i < 3; i++)
                  NavigationDestination(
                      icon: Icon(_icons[i]),
                      selectedIcon: Icon(_selected[i]),
                      label: _titles[i]),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: _openAdd,
          icon: const Icon(Icons.add),
          label: const Text('Add expense')),
    );
  }
}
