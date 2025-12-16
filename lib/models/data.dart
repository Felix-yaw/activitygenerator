class Welcome {
  String activity;
  double availability;
  String type;
  int participants;
  double price;
  String accessibility;
  String duration;
  bool kidFriendly;
  String link;
  String key;

  Welcome({
    required this.activity,
    required this.availability,
    required this.type,
    required this.participants,
    required this.price,
    required this.accessibility,
    required this.duration,
    required this.kidFriendly,
    required this.link,
    required this.key,
  });

  factory Welcome.fromJson(Map<String, dynamic> json) {
    return Welcome(
      activity: json['activity'] ?? '',
      availability: (json['availability'] ?? 0.0).toDouble(),
      type: json['type'] ?? '',
      participants: json['participants'] ?? 0,
      price: (json['price'] ?? 0.0).toDouble(),
      accessibility: json['accessibility']?.toString() ?? '',
      duration: json['duration']?.toString() ?? '',
      kidFriendly: json['kidFriendly'] ?? false,
      link: json['link'] ?? '',
      key: json['key'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'activity': activity,
      'availability': availability,
      'type': type,
      'participants': participants,
      'price': price,
      'accessibility': accessibility,
      'duration': duration,
      'kidFriendly': kidFriendly,
      'link': link,
      'key': key,
    };
  }
}
