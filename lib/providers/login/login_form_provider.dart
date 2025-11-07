import 'package:flutter/material.dart';

class LoginFormProvider with ChangeNotifier {
  // 🔑 Clave global del formulario
  final formKey = GlobalKey<FormState>();

  // 🧩 Campos del formulario
  String email = '';
  String password = '';

  // 🔄 Estado de carga
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // ✅ Validación del formulario
  bool isValidForm() {
    return formKey.currentState?.validate() ?? false;
  }
}
