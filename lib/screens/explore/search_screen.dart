import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/destination_card.dart';
import '../../models/destination_model.dart';
import '../../providers/destination_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DestinationProvider>();
    final List<DestinationModel> results = provider.search(query);

    return Scaffold(
      appBar: AppBar(title: const Text('Search destinations')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(
              autofocus: true,
              onChanged: (value) => setState(() => query = value),
              decoration: const InputDecoration(
                hintText: 'Search city or country',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 0, 4, 20),
              itemCount: results.length,
              itemBuilder: (_, index) =>
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: DestinationCard(destination: results[index]),
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
