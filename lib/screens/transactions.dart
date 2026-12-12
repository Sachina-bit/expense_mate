// Screen 2: searchable, filterable list of expenses.
import 'package:flutter/material.dart';
import '../models.dart';
import '../widgets.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});
  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String _query = '';
  String _filter = 'All';

  /// Adaptive dialog: Material on Android, Cupertino style on iOS.
  Future<void> _confirmDelete(Expense e) async {
    final ok = await showAdaptiveDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        title: const Text('Delete expense?'),
        content: Text('Remove "${e.title}" from your list?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok == true) store.remove(e.id);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final shown = store.items.where((e) =>
            (_filter == 'All' || e.category == _filter) &&
            e.title.toLowerCase().contains(_query.toLowerCase())).toList();
        return ResponsiveBody(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                decoration: const InputDecoration(
                    labelText: 'Search expenses', prefixIcon: Icon(Icons.search)),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(children: [
                for (final c in ['All', ...categoryIcons.keys])
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(c),
                      selected: _filter == c,
                      onSelected: (_) => setState(() => _filter = c),
                    ),
                  ),
              ]),
            ),
            Expanded(
              child: shown.isEmpty
                  ? const Center(child: Text('No expenses match your search.'))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 96),
                      itemCount: shown.length,
                      itemBuilder: (_, i) => ExpenseTile(
                          expense: shown[i], onDelete: () => _confirmDelete(shown[i])),
                    ),
            ),
          ]),
        );
      },
    );
  }
}
