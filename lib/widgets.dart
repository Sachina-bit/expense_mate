// Reusable widgets shared by all screens.
import 'package:flutter/material.dart';
import 'models.dart';

const _months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
String fmtDate(DateTime d) => '${d.day} ${_months[d.month - 1]}';

/// Limits content width so it stays readable on tablets and wide windows.
class ResponsiveBody extends StatelessWidget {
  const ResponsiveBody({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720), child: child));
}

/// A single transaction row. Delete button only shows when onDelete is set.
class ExpenseTile extends StatelessWidget {
  const ExpenseTile({super.key, required this.expense, this.onDelete});
  final Expense expense;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final e = expense;
    return ListTile(
      minVerticalPadding: 8,
      leading: CircleAvatar(child: Icon(categoryIcons[e.category])),
      title: Text(e.title),
      subtitle: Text('${e.category} • ${fmtDate(e.date)} • ${e.method}'),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(store.money(e.amount), style: Theme.of(context).textTheme.titleMedium),
        if (onDelete != null)
          IconButton(
              tooltip: 'Delete ${e.title}',
              icon: const Icon(Icons.delete_outline),
              onPressed: onDelete),
      ]),
    );
  }
}

/// Progress bar showing spent vs limit. Turns red and says "over budget"
/// (text, not colour alone) when the limit is exceeded.
class BudgetBar extends StatelessWidget {
  const BudgetBar({super.key, required this.label, required this.spent,
      required this.limit, this.icon});
  final String label;
  final double spent, limit;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final over = spent > limit;
    return Semantics(
      label: '$label: spent ${store.money(spent)} of ${store.money(limit)}'
          '${over ? ', over budget' : ''}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            if (icon != null) ...[Icon(icon, size: 20), const SizedBox(width: 8)],
            Expanded(child: Text(label, style: Theme.of(context).textTheme.titleSmall)),
            Text('${store.money(spent)} / ${store.money(limit)}'),
          ]),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: (spent / limit).clamp(0.0, 1.0).toDouble(),
              minHeight: 10,
              color: over ? cs.error : cs.primary,
              backgroundColor: cs.surfaceContainerHighest,
            ),
          ),
          if (over)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text('Over budget by ${store.money(spent - limit)}',
                  style: TextStyle(color: cs.error)),
            ),
        ]),
      ),
    );
  }
}
