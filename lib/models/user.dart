class Role {
  final int id;
  final String nombre;

  Role({
    required this.id,
    required this.nombre,
  });

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['id'],
      nombre: json['nombre'],
    );
  }
}

class User {
  final int id;
  final String nombre;
  final String apellidos;
  final String email;
  final String tipo; // este es el "rol principal" (tipo de usuario)
  final List<Role> roles;

  User({
    required this.id,
    required this.nombre,
    required this.apellidos,
    required this.email,
    required this.tipo,
    required this.roles,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    var rolesFromJson = json['roles'] as List;
    List<Role> roleList = rolesFromJson.map((r) => Role.fromJson(r)).toList();

    return User(
      id: json['id'],
      nombre: json['nombre'],
      apellidos: json['apellidos'],
      email: json['email'],
      tipo: json['tipo'],
      roles: roleList,
    );
  }
}
