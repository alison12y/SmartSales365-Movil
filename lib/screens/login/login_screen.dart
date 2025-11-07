import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:smart_sales365_movil/providers/providers.dart';
import 'package:smart_sales365_movil/providers/login/login_form_provider.dart';
import 'package:smart_sales365_movil/services/auth/auth_service.dart';
import 'package:smart_sales365_movil/screens/login/register_screen.dart';
import 'package:smart_sales365_movil/screens/login/home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFB),
      body: Stack(
        children: [
          // --- Elementos decorativos ---
          Positioned(
            top: -100,
            right: -100,
            child: _decorativeCircle(300, [Color(0xFF58C9E8).withOpacity(0.3), Color(0xFF58C9E8).withOpacity(0.1)]),
          ),
          Positioned(
            top: 120,
            left: -80,
            child: _solidCircle(200, const Color(0xFFF28B2A).withOpacity(0.25)),
          ),
          Positioned(
            bottom: -150,
            left: 50,
            child: _decorativeCircle(350, [Color(0xFF007BFF).withOpacity(0.2), Color(0xFF007BFF).withOpacity(0.05)]),
          ),
          Positioned(
            bottom: 100,
            right: -50,
            child: _solidCircle(150, const Color(0xFFF28B2A).withOpacity(0.2)),
          ),

          // --- Contenido principal ---
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 600;
              return Center(
                child: SingleChildScrollView(
                  child: SizedBox(
                    width: isWide ? 400 : double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: ChangeNotifierProvider(
                        create: (_) => LoginFormProvider(),
                        child: const _LoginForm(),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _decorativeCircle(double size, List<Color> colors) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(colors: colors),
      ),
    );
  }

  Widget _solidCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

class _LoginForm extends StatefulWidget {
  const _LoginForm();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeIn));
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formProvider = Provider.of<LoginFormProvider>(context);
    final authService = Provider.of<AuthService>(context, listen: false);

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Form(
          key: formProvider.formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- LOGO DE LA MARCA ---
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset(
                  'assets/utils/logo1..png',
                  height: 100,
                ),
              ),
              const SizedBox(height: 30),

              // --- TÍTULO Y SUBTÍTULO ---
              const Text(
                "SMART SALES 365",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3748),
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Tu asistente inteligente para potenciar tus ventas",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 50),

              // --- EMAIL ---
              _inputField(
                hint: 'Correo electrónico',
                icon: Icons.email_outlined,
                onChanged: (v) => formProvider.email = v.trim(),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingrese su correo';
                  final emailRegExp = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
                  if (!emailRegExp.hasMatch(v)) return 'Correo no válido';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // --- CONTRASEÑA ---
              _inputField(
                hint: 'Contraseña',
                icon: Icons.lock_outline,
                obscureText: _obscurePassword,
                suffix: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: Colors.grey.shade400,
                  ),
                  onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                ),
                onChanged: (v) => formProvider.password = v.trim(),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingrese su contraseña';
                  if (v.length < 6) return 'Debe tener al menos 6 caracteres';
                  return null;
                },
              ),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    '¿Olvidaste tu contraseña?',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // --- BOTÓN LOGIN ---
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF28B2A),
                    shadowColor: const Color(0xFFF28B2A).withOpacity(0.3),
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: formProvider.isLoading
                      ? null
                      : () async {
                          FocusScope.of(context).unfocus();
                          if (!formProvider.isValidForm()) return;

                          formProvider.isLoading = true;
                          await Future.delayed(const Duration(seconds: 2));
                          final response =
                              await authService.login(formProvider.email, formProvider.password);
                          formProvider.isLoading = false;

                          if (response == 'correcto') {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => const HomeScreen()),
                            );
                          } else {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text('Error al iniciar sesión'),
                                content: Text(response),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Cerrar'),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                  child: formProvider.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'INICIAR SESIÓN',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 40),

              // --- ENLACE DE REGISTRO ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "¿No tienes cuenta? ",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const RegisterScreen()));
                    },
                    child: const Text(
                      "Regístrate aquí",
                      style: TextStyle(
                        color: Color(0xFF007BFF),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- INPUT FIELD REUTILIZABLE ---
  Widget _inputField({
    required String hint,
    required IconData icon,
    bool obscureText = false,
    Widget? suffix,
    required void Function(String) onChanged,
    required String? Function(String?) validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.grey.shade400),
          suffixIcon: suffix,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),
        obscureText: obscureText,
        onChanged: onChanged,
        validator: validator,
      ),
    );
  }
}