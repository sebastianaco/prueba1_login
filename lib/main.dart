import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // Definición color rojo INACAP
  static const Color inacapRed = Color(0xFFB71C1C);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login INACAP',
      theme: ThemeData(
        primaryColor: inacapRed,
        appBarTheme: AppBarTheme(backgroundColor: inacapRed),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(backgroundColor: inacapRed),
        ),
      ),
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Key para controlar el formulario y validaciones
  final _formKey = GlobalKey<FormState>();
  // Controladores para obtener textos ingresados por el usuario
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  // Método para validar y procesar el login
  void _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      // Simular un retraso en la autenticación
      await Future.delayed(const Duration(seconds: 4));
      setState(() {
        _isLoading = false;
      });
      // Si validación correcta, navegar a la pantalla de bienvenida
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => WelcomePage(email: _emailController.text),
        ),
      );
    }
    // Si hay errores, se muestran automáticamente en los campos
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('INACAP')),
      body: Stack(
        children: [
          Center(
            child: SizedBox(
              width: 200,
              height: 200,
              child: Image.network(
                'https://media.licdn.com/dms/image/v2/C560BAQFW4alUTvpiZQ/company-logo_200_200/company-logo_200_200/0/1631344716830?e=2147483647&v=beta&t=ODpy03jA-Rg2D6oRsf3moYLGDEJYPiCBIPr7rZS5v2g', // IMAGEN DE INTERNET
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Center(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Campo correo electrónico
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: 'Correo electrónico',
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Ingrese correo electrónico';
                        }
                        if (!value.contains('@')) {
                          return 'Ingrese un correo válido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    // Campo contraseña
                    TextFormField(
                      controller: _passwordController,
                      decoration: const InputDecoration(
                        labelText: 'Contraseña',
                      ),
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Ingrese contraseña';
                        }
                        if (value.length < 6) {
                          return 'La contraseña debe tener al menos 6 caracteres';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    // Botón de inicio de sesión
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _submit,
                        child: _isLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('Ingresar'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Pantalla bienvenida con mensaje personalizado que incluye correo
class WelcomePage extends StatelessWidget {
  final String email;

  const WelcomePage({Key? key, required this.email}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bienvenida')),
      body: Center(
        child: Text('Bienvenido, $email', style: const TextStyle(fontSize: 20)),
      ),
    );
  }
}
