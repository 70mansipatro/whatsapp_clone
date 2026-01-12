class UserModel {
  final String uid;
  final String name;
  final String phone;
  final bool isOnline;

  UserModel({required this.uid, required this.name, required this.phone, required this.isOnline});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    uid: json['uid'],
    name: json['name'],
    phone: json['phone'],
    isOnline: json['isOnline'],
  );
}
