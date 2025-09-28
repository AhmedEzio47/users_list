class UserModel {
  final int id;
  final String email;
  final String phone;
  final String website;
  final String? avatar;
  final String? firstName;
  final String? lastName;

  String get name => firstName == null && lastName == null
      ? 'Guest user'
      : '$firstName $lastName';

  String get username =>
      '${firstName?.toLowerCase()}-${lastName?.toLowerCase()}-$id';

  const UserModel({
    required this.id,
    required this.email,
    required this.phone,
    required this.website,
    this.avatar,
    this.firstName,
    this.lastName,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      firstName: json['first_name'],
      lastName: json['last_name'],
      avatar: json['avatar'],
      email: json['email'] ?? 'no-email@example.com',
      phone: json['phone'] ?? 'No phone',
      website: json['website'] ?? 'No website',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'email': email, 'phone': phone, 'website': website};
  }
}
