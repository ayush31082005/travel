import 'package:flutter/material.dart';

import '../../core/widgets/custom_button.dart';
import '../../models/package_model.dart';
import 'booking_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final PackageModel package;
  final int travellers;
  final int total;

  const PaymentScreen({
    super.key,
    required this.package,
    required this.travellers,
    required this.total,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String method = 'UPI';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          RadioListTile(
            value: 'UPI',
            groupValue: method,
            onChanged: (value) => setState(() => method = value!),
            title: const Text('UPI'),
            subtitle: const Text('Google Pay, PhonePe, Paytm'),
          ),
          RadioListTile(
            value: 'Card',
            groupValue: method,
            onChanged: (value) => setState(() => method = value!),
            title: const Text('Credit / Debit Card'),
          ),
          RadioListTile(
            value: 'Net Banking',
            groupValue: method,
            onChanged: (value) => setState(() => method = value!),
            title: const Text('Net Banking'),
          ),
          const SizedBox(height: 20),
          CustomButton(
            text: 'Pay Securely',
            icon: Icons.lock,
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => BookingSuccessScreen(
                  package: widget.package,
                  travellers: widget.travellers,
                  total: widget.total,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
