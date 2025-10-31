import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final fs = Provider.of<FirestoreService>(context);

    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFC1C9FF),
      appBar: AppBar(
        title: const Text(" Attendance"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month, color: Colors.white),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: selectedDate,
                firstDate: DateTime(2024),
                lastDate: DateTime(2030),
              );
              if (picked != null) {
                setState(() => selectedDate = picked);
                fs.setSelectedDate(picked);
              }
            },
          )
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: fs.studentsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text("Error loading students"));
          }

          final students = snapshot.data?.docs ?? [];
          if (students.isEmpty) {
            return const Center(child: Text("No students found"));
          }

          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.04,
              vertical: size.height * 0.01,
            ),
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final s = students[index];
                final name = s['name'] ?? "Unnamed";
                final email = s['email'] ?? "No email";

                return Card(
                  color: Colors.orangeAccent.shade100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  elevation: 2,
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.blueAccent.shade100,
                      child: Text(
                        name.isNotEmpty ? name[0].toUpperCase() : "?",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                    title: Text(
                      name,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 16),
                    ),
                    subtitle: Text(email),
                    trailing: AttendanceSwitch(studentId: s.id),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurpleAccent,
        label: const Text("Save Attendance",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
        icon: const Icon(Icons.save, color: Colors.white),
        onPressed: () async {
          await fs.saveAllMarkedAttendance();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text(" Attendance saved successfully")),
            );
          }
        },
      ),
    );
  }
}

class AttendanceSwitch extends StatefulWidget {
  final String studentId;
  const AttendanceSwitch({super.key, required this.studentId});

  @override
  State<AttendanceSwitch> createState() => _AttendanceSwitchState();
}

class _AttendanceSwitchState extends State<AttendanceSwitch> {
  bool present = true;

  @override
  Widget build(BuildContext context) {
    final fs = Provider.of<FirestoreService>(context, listen: false);

    return Switch(
      value: present,
      onChanged: (v) {
        setState(() => present = v);
        fs.markAttendanceTemp(widget.studentId, v);
      },
      activeColor: Colors.green,
      inactiveThumbColor: Colors.red,
      inactiveTrackColor: Colors.redAccent.shade100,
    );
  }
}
