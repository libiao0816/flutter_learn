class User {
  final String name;
  final int age;
  final String? email;
  final RoleCode role;

  const User({
    required this.name,
    required this.age,
    this.email,
    this.role = RoleCode.pw,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    name: json['name'],
    age: json['age'],
    email: json['email'],
    role: RoleCode.values[json['role']],
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'age': age,
    'email': email,
    'role': role.code,
  };

  @override
  String toString() => toJson().toString();

  User copyWith({String? name, int? age, String? email, RoleCode? role}) =>
      User(
        name: name ?? this.name,
        age: age ?? this.age,
        email: email ?? this.email,
        role: role ?? this.role,
      );
}

enum RoleCode {
  pw(1),
  pe(2);

  final int code;
  const RoleCode(this.code);
}
