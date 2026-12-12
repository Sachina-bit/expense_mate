// Screen 4: monthly budget slider + per-category progress.
import 'package:flutter/material.dart';
import '../models.dart';
import '../widgets.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final t = Theme.of(context).textTheme;
        return ResponsiveBody(
          child: ListView(padding: const EdgeInsets.fromLTRB(16, 16, 16, 96), children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Monthly budget', style: t.titleMedium),
                  Text(store.money(store.monthlyBudget),
                      style: t.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                  Slider(
                    value: store.monthlyBudget,
                    min: 300,
                    max: 3000,
                    divisions: 27,
                    label: store.money(store.monthlyBudget),
                    semanticFormatterCallback: (v) => 'Monthly budget ${store.money(v)}',
                    onChanged: store.setBudget,
                  ),
                ]),
              ),
            ),
            const SizedBox(height: 16),
            Text('By category', style: t.titleLarge),
            for (final c in categoryIcons.keys)
              BudgetBar(
                  label: c,
                  icon: categoryIcons[c],
                  spent: store.spentIn(c),
                  limit: store.categoryBudgets[c]!),
          ]),
        );
      },
    );
  }
}
