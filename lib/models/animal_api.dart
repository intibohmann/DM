class AnimalAPI {
  final String? name;
  final String? kingdom;
  final List<String>? locations;

  AnimalAPI({
    this.name,
    this.kingdom,
    this.locations,
  });

  factory AnimalAPI.fromJson(Map<String, dynamic> json) {
    return AnimalAPI(
      name: json['name'],
      kingdom: json['taxonomy']?['kingdom'],
      locations: (json['locations'] as List?)?.map((e) => e.toString()).toList(),
    );
  }
}
