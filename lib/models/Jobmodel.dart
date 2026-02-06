class JobModel {
  final String id;
  final String title;
  final String description;
  final String location;

  JobModel({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      id: json["_id"],
      title: json["title"],
      description: json["description"],
      location: json["location"],
    );
  }
   Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "title": title,
      "description": description,
      "location": location,
    };
  }
}
