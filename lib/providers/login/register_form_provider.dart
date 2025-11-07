import 'package:flutter/material.dart';

class RegisterFormProvider with ChangeNotifier {
  // 🔑 Clave global del formulario
  final formKey = GlobalKey<FormState>();

  // 🧩 Campos del formulario
  String email = '';
  String password = '';
  String confirmPassword = '';

  // 🔄 Estado de carga
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  //  Verifica si el formulario es válido
  bool isValidForm() {
    return formKey.currentState?.validate() ?? false;
  }
}
