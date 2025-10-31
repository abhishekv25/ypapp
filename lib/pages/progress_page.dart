import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firestore_service.dart';
import '../widgets/progress_bar.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    final fs = Provider.of<FirestoreService>(context, listen: false);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Student Progress',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: fs.resultsStream(),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snap.hasData || snap.data!.docs.isEmpty) {
                  return const Center(
                      child: Text('No results to show progress'));
                }

                final docs = snap.data!.docs;
                final items = docs
                    .map((d) {
                  final marks = (d['marks'] ?? 0) as num;
                  final total = (d['total'] ?? 1) as num;
                  return (marks / total) * 100;
                })
                    .toList()
                    .reversed
                    .toList();

                final avg = items.isNotEmpty
                    ? (items.reduce((a, b) => a + b) / items.length)
                    .toStringAsFixed(1)
                    : '-';

                return Column(
                  children: [
                    SizedBox(
                      height: 220,
                      child: ProgressChart(values: items),
                    ),
                    const SizedBox(height: 16),
                    Text('Average: $avg%'),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
