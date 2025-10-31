import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FirestoreService extends ChangeNotifier {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String get uid => _auth.currentUser!.uid;


  CollectionReference<Map<String, dynamic>> userCol(String path) =>
      _db.collection('users').doc(uid).collection(path);


  Stream<QuerySnapshot<Map<String, dynamic>>> studentsStream() =>
      _db.collection('users').snapshots();

  // Temporary attendance map (not saved until Save button is pressed)
  final Map<String, bool> _tempAttendance = {};

  DateTime _selectedDate = DateTime.now();
  DateTime get selectedDate => _selectedDate;


  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }


  void markAttendanceTemp(String studentId, bool present) {
    _tempAttendance[studentId] = present;
    notifyListeners();
  }


  Future<void> saveAllMarkedAttendance() async {
    final dateKey = "${_selectedDate.year}-${_selectedDate.month}-${_selectedDate.day}";

    WriteBatch batch = _db.batch();
    for (var entry in _tempAttendance.entries) {
      final ref = _db
          .collection('attendance')
          .doc(dateKey)
          .collection('students')
          .doc(entry.key);
      batch.set(ref, {
        'studentId': entry.key,
        'present': entry.value,
        'date': Timestamp.fromDate(_selectedDate),
        'markedBy': uid,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    await batch.commit();
    _tempAttendance.clear();
    notifyListeners();
  }


  Stream<QuerySnapshot<Map<String, dynamic>>> attendanceStream() =>
      _db.collection('attendance').orderBy('date', descending: true).snapshots();


  Future<void> addAttendance(DateTime date, bool present) async {
    await userCol('attendance').add({
      'date': date,
      'present': present,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }


  Stream<QuerySnapshot<Map<String, dynamic>>> notesStream() =>
      userCol('notes').orderBy('createdAt', descending: true).snapshots();

  Future<void> addNote(String title, String content) async {
    await userCol('notes').add({
      'title': title,
      'content': content,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }


  Stream<QuerySnapshot<Map<String, dynamic>>> scheduleStream() =>
      userCol('schedule').orderBy('start').snapshots();

  Future<void> addSchedule(String title, DateTime start, DateTime end) async {
    await userCol('schedule').add({
      'title': title,
      'start': start,
      'end': end,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }


  Stream<QuerySnapshot<Map<String, dynamic>>> resultsStream() =>
      userCol('results').orderBy('date', descending: true).snapshots();

  Future<void> addResult(
      String subject, double marks, double total, DateTime date) async {
    await userCol('results').add({
      'subject': subject,
      'marks': marks,
      'total': total,
      'date': date,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }


  Stream<QuerySnapshot<Map<String, dynamic>>> progressStream() =>
      userCol('progress').orderBy('subject').snapshots();

  Future<void> addProgress(String subject, double percentage) async {
    await userCol('progress').add({
      'subject': subject,
      'percentage': percentage,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // 🟩 CREATE NEW USER
  Future<void> createUser(String name, String email) async {
    await _db.collection('users').doc(uid).set({
      'name': name,
      'email': email,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
