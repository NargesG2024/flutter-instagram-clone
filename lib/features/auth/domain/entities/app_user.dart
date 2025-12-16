class AppUser {
  final String uid;
  final String email;
  final String name;

  AppUser({required this.email, required this.name, required this.uid});

  // convert to Json
  Map<String, dynamic> tojson() {
    return {'uid': uid, 'email': email, 'name': name};
  }

  //reverse
  factory AppUser.fromJson(Map<String, dynamic> jsonUser) {
    return AppUser(
      uid: jsonUser['uid'],
      email: jsonUser['email'],
      name: jsonUser['name'],
    );
  }
}
