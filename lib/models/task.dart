class Task {
  String name;
  bool isDone;
  String priority;

  Task({required this.name, this.isDone = false, this.priority = 'Medium'});

  Map<String, dynamic> toJson() => {
    'name': name,
    'isDone': isDone,
    'priority': priority,
  };

  static Task fromJson(Map<String, dynamic> json) => Task(
    name: json['name'],
    isDone: json['isDone'],
    priority: json['priority'],
  );
}
