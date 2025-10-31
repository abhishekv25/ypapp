

class AttendanceModel {
  String id;
  DateTime date;
  bool present;


  AttendanceModel({required this.id, required this.date, required this.present});


  factory AttendanceModel.fromMap(String id, Map<String, dynamic> map) {
    return AttendanceModel(
      id: id,
      date: (map['date'] as DateTime?) ?? (map['date'] as dynamic),
      present: map['present'] ?? false,
    );
  }
}