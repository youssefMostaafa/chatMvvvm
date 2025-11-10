class MyUser {
  static String collectionName='users';
  String? id;
  String? name;
  String? email;
  MyUser({required this.email, required this.name, required this.id});

  MyUser.fromJson(Map<String, dynamic> json):this(
    name: json['name'],
    email: json['email'],
    id: json['id']
  );
  Map<String,dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'id': id,
    };
  }
}