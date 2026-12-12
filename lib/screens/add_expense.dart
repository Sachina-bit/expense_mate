// Screen 3: form with validation (route-based navigation).
import 'package:flutter/material.dart';
import '../models.dart';
import '../widgets.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});
  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _amount = TextEditingController();
  String? _category;
  String _method = paymentMethods.first;
  DateTime _date = DateTime.now();
  bool _categoryError = false;

  @override
  void dispose() {
    _title.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
        context: context,
        initialDate: _date,
        firstDate: DateTime(2020),
        lastDate: DateTime.now());
    if (d != null) setState(() => _date = d);
  }

  void _save() {
    setState(() => _categoryError = _category == null);
    if (_form.currentState!.validate() && _category != null) {
      store.add(Expense(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: _title.text.trim(),
        amount: double.parse(_amount.text.trim()),
        category: _category!,
        date: _date,
        method: _method,
      ));
      Navigator.pop(context, true); // true = saved
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Add expense')),
      body: ResponsiveBody(
        child: Form(
          key: _form,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            TextFormField(
              controller: _title,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'What did you spend on?'),
              validator: (v) {
                final s = v?.trim() ?? '';
                if (s.isEmpty) return 'Enter what you spent on.';
                if (s.length > 40) return 'Keep the title under 40 characters.';
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _amount,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Amount', prefixText: '\$ '),
              validator: (v) {
                final n = double.tryParse((v ?? '').trim());
                if (n == null) return 'Enter an amount like 12.50.';
                if (n <= 0) return 'Amount must be more than 0.';
                if (n > 100000) return 'That amount looks too large. Check it.';
                return null;
              },
            ),
            const SizedBox(height: 20),
            Text('Category', style: t.titleMedium),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final c in categoryIcons.keys)
                ChoiceChip(
                  avatar: Icon(categoryIcons[c], size: 18),
                  label: Text(c),
                  selected: _category == c,
                  onSelected: (_) => setState(() {
                    _category = c;
                    _categoryError = false;
                  }),
                ),
            ]),
            if (_categoryError)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text('Choose a category.',
                    style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            const SizedBox(height: 20),
            Text('Payment method', style: t.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: [for (final m in paymentMethods) ButtonSegment(value: m, label: Text(m))],
              selected: {_method},
              onSelectionChanged: (s) => setState(() => _method = s.first),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_today),
              label: Text('Date: ${fmtDate(_date)}'),
            ),
            const SizedBox(height: 28),
            Row(children: [
              Expanded(
                  child: OutlinedButton(
                      onPressed: () => Navigator.pop(context), child: const Text('Cancel'))),
              const SizedBox(width: 12),
              Expanded(
                  child: FilledButton(onPressed: _save, child: const Text('Save expense'))),
            ]),
          ]),
        ),
      ),
    );
  }
}
