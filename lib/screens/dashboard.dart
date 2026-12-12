// Screen 1: monthly summary + recent transactions.
import 'package:flutter/material.dart';
import '../models.dart';
import '../widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onSeeAll});
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final t = Theme.of(context).textTheme;
        final left = store.monthlyBudget - store.totalSpent;

        final summary = Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Semantics(
              label: 'Spent ${store.money(store.totalSpent)} of '
                  '${store.money(store.monthlyBudget)} this month',
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Spent this month', style: t.titleMedium),
                const SizedBox(height: 4),
                Text(store.money(store.totalSpent),
                    style: t.displaySmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                BudgetBar(label: 'Monthly budget', spent: store.totalSpent, limit: store.monthlyBudget),
                Text(left >= 0
                    ? '${store.money(left)} left to spend'
                    : 'You are ${store.money(-left)} over budget'),
              ]),
            ),
          ),
        );

        final recent = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text('Recent expenses', style: t.titleLarge)),
            TextButton(onPressed: onSeeAll, child: const Text('See all')),
          ]),
          if (store.items.isEmpty)
            const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No expenses yet. Tap "Add expense" to start.'))
          else
            for (final e in store.items.take(3)) ExpenseTile(expense: e),
        ]);

        // LayoutBuilder: two columns on wide screens, one column on phones.
        return ResponsiveBody(
          child: LayoutBuilder(builder: (context, c) {
            final twoCol = c.maxWidth >= 700;
            return ListView(padding: const EdgeInsets.fromLTRB(16, 16, 16, 96), children: [
              twoCol
                  ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Flexible(child: summary),
                      const SizedBox(width: 16),
                      Expanded(child: recent),
                    ])
                  : Column(children: [summary, const SizedBox(height: 16), recent]),
            ]);
          }),
        );
      },
    );
  }
}
