// 🌐 Flutter base
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

//  Importaciones del proyecto
import 'package:smart_sales365_movil/components/components.dart'; // Componentes reutilizables (botones, inputs, etc.)
import 'package:smart_sales365_movil/screens/screens.dart';       // Pantallas principales
import 'package:smart_sales365_movil/services/auth/auth_service.dart'; // Servicio de autenticación (login, registro)
import 'package:smart_sales365_movil/providers/providers.dart';                    // Manejo de estado global

// Punto de entrada principal de la aplicación
void main() {
  runApp(const AppState()); // Inicia el widget principal de estado
}

// ------------------------------------------------------------
// 🔹 Clase principal que controla el estado global de la app
// ------------------------------------------------------------
class AppState extends StatefulWidget {
  const AppState({super.key});

  @override
  State<AppState> createState() => _AppStateState();
}

class _AppStateState extends State<AppState> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      //  Aquí se registran todos los "providers" (servicios globales)
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()), // Servicio de autenticación disponible para toda la app
      ],
      child: const MyApp(), // Llama a la aplicación principal
    );
  }
}

// ------------------------------------------------------------
// Clase principal de la aplicación (estructura y rutas)
// ------------------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //  CONFIGURACIÓN GENERAL
      debugShowCheckedModeBanner: false, // Oculta la cinta roja de “DEBUG”
      title: 'Smart Sales 365',          // Título de la aplicación

      // --------------------------------------------------------
      //  RUTAS DE NAVEGACIÓN
      // --------------------------------------------------------
      initialRoute: 'splash', // Ruta inicial al abrir la app
      routes: {
        // Ruta principal (Home)
        '/': (_) => const HomeScreen(),

        // Pantalla de bienvenida o carga
        'splash': (_) => const SplashScreen(),

        // Pantalla de inicio de sesión
        'login': (_) => const LoginScreen(),

        // Pantalla de registro (comentada, se puede activar luego)
        'register': (_) => const RegisterScreen(),
        // Pantalla de productos
        'productos': (_) => const ProductosScreen(),
        
      },

      // --------------------------------------------------------
      //  TEMA VISUAL (COLORES, ESTILOS)
      // --------------------------------------------------------
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 240, 230, 230), // Fondo blanco
        appBarTheme: const AppBarTheme(
          elevation: 0, // Sin sombra
          color: Color.fromARGB(255, 51, 126, 177), // Azul principal del encabezado
        ),
      ),
    );
  }
}