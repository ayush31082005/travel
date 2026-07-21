import 'package:flutter/material.dart';

import '../../core/widgets/custom_button.dart';
import 'transport_details_screen.dart';

class TransportScreen extends StatefulWidget {
  const TransportScreen({super.key});

  @override
  State<TransportScreen> createState() => _TransportScreenState();
}

class _TransportScreenState extends State<TransportScreen> {
  String type = 'Flight';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transport Search')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'Flight', icon: Icon(Icons.flight), label: Text('Flight')),
              ButtonSegment(value: 'Train', icon: Icon(Icons.train), label: Text('Train')),
              ButtonSegment(value: 'Bus', icon: Icon(Icons.directions_bus), label: Text('Bus')),
            ],
            selected: {type},
            onSelectionChanged: (value) => setState(() => type = value.first),
          ),
          const SizedBox(height: 20),
          const TextField(
            decoration: InputDecoration(
              labelText: 'From',
              prefixIcon: Icon(Icons.trip_origin),
            ),
          ),
          const SizedBox(height: 14),
          const TextField(
            decoration: InputDecoration(
              labelText: 'To',
              prefixIcon: Icon(Icons.location_on_outlined),
            ),
          ),
          const SizedBox(height: 14),
          const TextField(
            readOnly: true,
            decoration: InputDecoration(
              labelText: 'Travel date',
              prefixIcon: Icon(Icons.calendar_month),
            ),
          ),
          const SizedBox(height: 20),
          CustomButton(
            text: 'Search $type',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => TransportDetailsScreen(type: type),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
