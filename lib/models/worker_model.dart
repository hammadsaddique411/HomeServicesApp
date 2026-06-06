class WorkerModel {
  final String name;
  final String phone;
  final String category;
  final String location;

  WorkerModel({
    required this.name,
    required this.phone,
    required this.category,
    required this.location,
  });

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "phone": phone,
      "category": category.toLowerCase().trim(),
      "location": location,
    };
  }

  factory WorkerModel.fromMap(Map<String, dynamic> map) {
    return WorkerModel(
      name: map["name"] ?? "",
      phone: map["phone"] ?? "",
      category: (map["category"] ?? "").toString().toLowerCase().trim(),
      location: map["location"] ?? "",
    );
  }
}
