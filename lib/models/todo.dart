// ignore_for_file: public_member_api_docs, sort_constructors_first

class ToDo {
  final int id;
  final String title;
  final String notes;
  bool isCompleted;
  final String category;
  final String time;
  final String date;

  ToDo({
    required this.id,
    required this.title,
    required this.notes,
    this.category = "general",
    this.isCompleted = false,
    this.time = '',
    this.date = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'notes': notes,
      'isCompleted': isCompleted,
      'category': category,
      'time': time,
      'date': date,
    };
  }

  factory ToDo.fromMap(Map<String, dynamic> map) {
    return ToDo(
      id: map['id'] as int,
      title: map['title'] as String,
      notes: map['notes'] as String,
      isCompleted: map['isCompleted'] as bool,
      category: map['category'] as String,
      time: map['time'] as String,
      date: map['date'] as String,
    );
  }
}
