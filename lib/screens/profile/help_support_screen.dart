import 'package:flutter/material.dart';

import '../../core/utils/helper.dart';
import '../../core/widgets/custom_button.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final message = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'How can we help?',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: message,
            maxLines: 6,
            decoration: const InputDecoration(
              hintText: 'Describe your issue...',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 18),
          CustomButton(
            text: 'Send Message',
            onPressed: () =>
                Helper.showMessage(context, 'Support request submitted'),
          ),
        ],
      ),
    );
  }
}
