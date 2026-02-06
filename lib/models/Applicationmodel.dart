class ApplicationModel {
  final String id;
  final String status;
  final String jobTitle;

  ApplicationModel({
    required this.id,
    required this.status,
    required this.jobTitle,
  });

  factory ApplicationModel.fromJson(Map<String, dynamic> json) {
    return ApplicationModel(
      id: json["_id"],
      status: json["status"],
      jobTitle: json["job"]["title"],
    );
  }
  
}
