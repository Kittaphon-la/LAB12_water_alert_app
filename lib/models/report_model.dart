class Report {
  int? id;
  String title;
  String description;
  String location;
  String status;

  Report({
    this.id,
    required this.title,
    required this.description,
    required this.location,
    this.status = "Pending",
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'location': location,
      'status': status,
    };
  }

  factory Report.fromMap(Map<String, dynamic> map) {
    return Report(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      location: map['location'],
      status: map['status'],
    );
  }
}