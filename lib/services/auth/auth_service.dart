import 'package:flutter/material.dart';

class AuthService with ChangeNotifier {
  // Simulación de usuarios locales (por ahora)
  final List<Map<String, String>> _usuarios = [
    {'email': 'cliente1@gmail.com', 'password': '123456'},
    {'email': 'cliente2@gmail.com', 'password': 'abc123'},
  ];

  // Estado interno de sesión simulada
  bool _logueado = false;

  //  Verifica si el usuario está logueado
  bool get isLogged => _logueado;

  //  Método usado por SplashScreen
  Future<bool> isLoggedIn() async {
    // Simulamos que consulta almacenamiento local
    await Future.delayed(const Duration(milliseconds: 500));
    return _logueado;
  }

  // Simulación de login
  Future<String> login(String email, String password) async {
    // Simular tiempo de red
    await Future.delayed(const Duration(seconds: 1));

    // Buscar usuario que coincida
    final usuario = _usuarios.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );

    if (usuario.isNotEmpty) {
      // Si existe, marcar sesión activa
      _logueado = true;
      notifyListeners();
      return 'correcto';
    } else {
      return 'Correo o contraseña incorrectos';
    }
  }

  // Simulación de registro (para CU11)
  Future<String> register(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    final existe = _usuarios.any((u) => u['email'] == email);
    if (existe) {
      return 'El correo ya está registrado';
    }

    _usuarios.add({'email': email, 'password': password});
    return 'correcto';
  }

  // Cerrar sesión (CU20)
  Future<void> logout() async {
    // Limpiar estado de sesión
    _logueado = false;
    notifyListeners();
  }

  // -----------------------------------------------------------------
  //  CUANDO TENGAS EL BACKEND REAL
  // Sustituirías login(), register() y isLoggedIn() por peticiones HTTP
  /*
  final response = await http.post(
    Uri.parse('https://tuapi.com/login'),
    body: {'email': email, 'password': password},
  );
  if (response.statusCode == 200) {
    // Guardar token y marcar sesión
    _logueado = true;
    notifyListeners();
    return 'correcto';
  } else {
    return 'Error al iniciar sesión';
  }
  */
  // -----------------------------------------------------------------
}