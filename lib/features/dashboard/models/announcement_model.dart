class AnnouncementModel {
  final int? id;
  final String title;
  final String content;
  final String category;
  final String urgency;
  final String? location;
  final String? eventDate;
  final String? eventTime;
  final String? authorName;
  final DateTime? createdAt;

  AnnouncementModel({
    this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.urgency,
    this.location,
    this.eventDate,
    this.eventTime,
    this.authorName,
    this.createdAt,
  });

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) {
    return AnnouncementModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? ''),
      title: (json['title'] ?? '').toString(),
      content: (json['content'] ?? '').toString(),
      category: (json['category'] ?? 'Umum').toString(),
      urgency: (json['urgency'] ?? 'Normal').toString(),
      location: json['location']?.toString(),
      eventDate: json['eventDate']?.toString(),
      eventTime: json['eventTime']?.toString(),
      authorName: json['authorName']?.toString(),
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt'].toString()) : null,
    );
  }
}
