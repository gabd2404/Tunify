class ProfileModel {
  final String name;
  final String email;
  final String created_at;
  final String updated_at;

  ProfileModel.toJson(Map<String, dynamic> json):
    name = json['name'] as String,
    email = json['email'] as String,
    created_at = json['created_at'] as String,
    updated_at = json['updated_at'] as String;
}