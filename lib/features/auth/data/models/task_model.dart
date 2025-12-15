class TaskModel {
  TaskModel({
    this.id,
    this.title,
    this.description,
    this.date,
    this.isDone = false,
    this.priority,
  });

  String? id;
  final String? title;
  final String? description;
  final DateTime? date;
  final bool? isDone;
  final int? priority;

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    bool? isDone,
    int? priority,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      isDone: isDone ?? this.isDone,
      priority: priority ?? this.priority,
    );
  }

  TaskModel.fromJson(Map<String, dynamic> json)
      : this(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    date: DateTime.fromMillisecondsSinceEpoch(json['date']),
    priority: json['priority'],
    isDone: json['isDone'],
  );

  Map<String, dynamic> toJson() {
    final normalizedDate = DateTime(date!.year, date!.month, date!.day);
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': normalizedDate.millisecondsSinceEpoch,
      'priority': priority,
      'isDone': isDone,
    };
  }
}
