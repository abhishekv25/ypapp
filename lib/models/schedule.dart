class ScheduleModel {
  String id;
  String title;
  DateTime start;
  DateTime end;


  ScheduleModel({required this.id, required this.title, required this.start, required this.end});


  factory ScheduleModel.fromMap(String id, Map<String, dynamic> map) => ScheduleModel(
    id: id,
    title: map['title'] ?? 'Class',
    start: (map['start'] as DateTime?) ?? DateTime.now(),
    end: (map['end'] as DateTime?) ?? DateTime.now().add(Duration(hours: 1)),
  );
}