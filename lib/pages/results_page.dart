import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';

class ResultsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final fs = Provider.of<FirestoreService>(context, listen: false);
    return Scaffold(
      backgroundColor: const Color(0xfff7f9fc),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          ' Results',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Your Academic Results',
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline,
                      color: Colors.blueAccent),
                  onPressed: () => showDialog(
                    context: context,
                    builder: (_) => AddResultDialog(),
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
                      child: Text(
                        'No results recorded yet 🧾',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    );
                  }

                  final docs = snap.data!.docs;
                  return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (_, i) {
                      final d = docs[i];
                      final date = (d['date'] as Timestamp).toDate();
                      final marks = d['marks'];
                      final total = d['total'];
                      final percentage =
                      total != 0 ? ((marks / total) * 100).toStringAsFixed(1) : '0';

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Card(
                          elevation: 2.5,
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 8),
                            leading: CircleAvatar(
                              backgroundColor: Colors.yellow,
                              child: const Icon(Icons.subject_outlined,
                                  color: Colors.green),
                            ),
                            title: Text(
                              d['subject'] ?? 'Unknown Subject',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 16),
                            ),
                            subtitle: Text(
                              'Marks: $marks / $total  |  ${percentage}%\nDate: ${date.toLocal().toString().split(' ')[0]}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.redAccent),
                              onPressed: () async {
                                await d.reference.delete();
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class AddResultDialog extends StatefulWidget {
  @override
  _AddResultDialogState createState() => _AddResultDialogState();
}

class _AddResultDialogState extends State<AddResultDialog> {
  final subjectC = TextEditingController();
  final marksC = TextEditingController();
  final totalC = TextEditingController();
  DateTime date = DateTime.now();
  bool saving = false;

  @override
  Widget build(BuildContext context) {
    final fs = Provider.of<FirestoreService>(context, listen: false);

    return AlertDialog(
      title: const Text('Add Class Result'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: subjectC,
              decoration: const InputDecoration(labelText: 'Subject'),
            ),
            TextField(
              controller: marksC,
              decoration: const InputDecoration(labelText: 'Marks Obtained'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              
              controller: totalC,
              decoration: const InputDecoration(labelText: 'Total Marks'),
              keyboardType: TextInputType.number,
            ),
            ListTile(
              title: Text('Date: ${date.toLocal()}'.split(' ')[0]),
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: date,
                  firstDate:
                  DateTime.now().subtract(const Duration(days: 3650)),
                  lastDate: DateTime.now().add(const Duration(days: 3650)),
                );
                if (d != null) setState(() => date = d);
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: saving
              ? null
              : () async {
            setState(() => saving = true);
            await fs.addResult(
              subjectC.text.trim(),
              double.tryParse(marksC.text.trim()) ?? 0.0,
              double.tryParse(totalC.text.trim()) ?? 0.0,
              date,
            );
            setState(() => saving = false);
            Navigator.of(context).pop();
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}