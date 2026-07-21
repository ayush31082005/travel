import 'package:flutter/material.dart';

class TransportDetailsScreen extends StatelessWidget {
  final String type;

  const TransportDetailsScreen({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$type Options')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: 4,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, index) => Card(
          child: ListTile(
            leading: CircleAvatar(
              child: Icon(type == 'Flight'
                  ? Icons.flight
                  : type == 'Train'
                      ? Icons.train
                      : Icons.directions_bus),
            ),
            title: Text('$type ${index + 1}'),
            subtitle: const Text('08:30 AM • 3h 20m • Direct'),
            trailing: const Text('₹4,999'),
          ),
        ),
      ),
    );
  }
}
