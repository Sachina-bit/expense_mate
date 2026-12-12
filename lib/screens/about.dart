// Screen 5: privacy controls and about (route-based navigation).
import 'package:flutter/material.dart';
import '../models.dart';
import '../widgets.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy and about')),
      body: ResponsiveBody(
        child: ListenableBuilder(
          listenable: store,
          builder: (context, _) => ListView(padding: const EdgeInsets.all(16), children: [
            // Adaptive switch: Material on Android, Cupertino on iOS.
            SwitchListTile.adaptive(
              title: const Text('Hide amounts on screen'),
              subtitle: const Text('Masks money values when others may be watching.'),
              value: store.hideAmounts,
              onChanged: store.setHideAmounts,
            ),
            const Divider(),
            const SizedBox(height: 8),
            Text('How ExpenseMate treats your data', style: t.titleLarge),
            const SizedBox(height: 8),
            const Text('• All expenses in this prototype are fictional demo data.\n'
                '• Nothing leaves your device. There is no account, location, '
                'contacts or bank access.\n'
                '• Only a title, amount, category, date and payment method are '
                'collected, and nothing more.'),
            const SizedBox(height: 20),
            Text('About', style: t.titleLarge),
            const SizedBox(height: 8),
            const Text('ExpenseMate UI/UX prototype built with Flutter.\n'
                'Student: Sachina Pathak (CIHE231641)\n'
                'ICT205 Mobile Application Development, Assessment 2.'),
          ]),
        ),
      ),
    );
  }
}
