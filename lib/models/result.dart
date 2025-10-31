class ResultModel {
  String id;
  String title;
  double average;
  DateTime date;


  ResultModel({required this.id, required this.title, required this.average, required this.date});


  factory ResultModel.fromMap(String id, Map<String, dynamic> map) => ResultModel(
    id: id,
    title: map['title'] ?? 'Result',
    average: (map['average'] as num?)?.toDouble() ?? 0.0,
    date: (map['date'] as DateTime?) ?? DateTime.now(),
  );
}