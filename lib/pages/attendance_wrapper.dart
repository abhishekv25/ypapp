import 'package:flutter/material.dart';
import 'attendance_page.dart';
import '../services/firestore_service.dart';
import 'package:provider/provider.dart';

class AttendancePageWrapper extends StatelessWidget {
  const AttendancePageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FirestoreService(),
      child: const AttendancePage(),
    );
  }
}
