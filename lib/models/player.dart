class Player {
  final int id;
  final String name;
  final String position;
  // Add more fields if needed, like team

  Player({required this.id, required this.name, required this.position});

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'],
      name: json['name'],
      position: json['position'],
    );
  }
}
