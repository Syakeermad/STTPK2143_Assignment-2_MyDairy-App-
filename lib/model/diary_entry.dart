class DiaryEntry {
  final int? id;
  final String title;
  final String content;
  final String dateTime;
  final String? imagePath; // Optional image path

  DiaryEntry({
    this.id,
    required this.title,
    required this.content,
    required this.dateTime,
    this.imagePath,
  });

  // Convert a DiaryEntry into a Map. The keys must correspond to the names of the
  // columns in the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'dateTime': dateTime,
      'imagePath': imagePath,
    };
  }

  // Convert a Map into a DiaryEntry.
  factory DiaryEntry.fromMap(Map<String, dynamic> map) {
    return DiaryEntry(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      dateTime: map['dateTime'],
      imagePath: map['imagePath'],
    );
  }
}
