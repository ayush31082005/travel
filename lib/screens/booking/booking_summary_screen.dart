import 'package:flutter/material.dart';

import '../../core/utils/price_formatter.dart';
import '../../core/widgets/custom_button.dart';
import '../../models/package_model.dart';
import 'payment_screen.dart';

class BookingSummaryScreen extends StatefulWidget {
  final PackageModel package;

  const BookingSummaryScreen({super.key, required this.package});

  @override
  State<BookingSummaryScreen> createState() => _BookingSummaryScreenState();
}

class _BookingSummaryScreenState extends State<BookingSummaryScreen> {
  int travellers = 1;

  @override
  Widget build(BuildContext context) {
    final total = widget.package.price * travellers;
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Summary')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                widget.package.imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(widget.package.title),
            subtitle: Text(
                '${widget.package.days} Days - ${widget.package.nights} Nights'),
          ),
          const Divider(height: 32),
          Row(
            children: [
              const Expanded(
                child: Text('Travellers',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
              IconButton(
                onPressed:
                    travellers > 1 ? () => setState(() => travellers--) : null,
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Text('$travellers'),
              IconButton(
                onPressed: () => setState(() => travellers++),
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _PriceRow(label: 'Package price', value: widget.package.price),
          _PriceRow(label: 'Travellers', value: travellers),
          const Divider(height: 32),
          _PriceRow(label: 'Total amount', value: total, bold: true),
          const SizedBox(height: 24),
          CustomButton(
            text: 'Proceed to Payment',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PaymentScreen(
                  package: widget.package,
                  travellers: travellers,
                  total: total,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final int value;
  final bool bold;

  const _PriceRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(
            label == 'Travellers' ? '$value' : PriceFormatter.format(value),
            style:
                TextStyle(fontWeight: bold ? FontWeight.w800 : FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
