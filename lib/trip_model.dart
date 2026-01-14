class Trip {
  final int id;
  final String title;
  final String date;
  String Status;
  final String pickup;
  final String drop;

  Trip({
    required this.id,
    required this.title,
    required this.date,
    required this.Status,
    required this.pickup,
    required this.drop,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'],
      title: json['title'],
      date: json['date'],
      Status: json['Status'],
      pickup: json['pickup'],
      drop: json['drop'],
    );
  }
}
