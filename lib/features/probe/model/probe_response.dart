class ProbeResponse {
  ProbeResponse({
    required this.id,
    required this.name,
    this.description,
  });

  final int id;
  final String name;
  final String? description;

  factory ProbeResponse.fromJson(Map<String, dynamic> json) {
    return ProbeResponse(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description ?? '',
    };
  }
}
