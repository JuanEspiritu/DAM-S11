import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final ThemeMode themeMode;
  const LoginPage(
      {Key? key, required this.onThemeModeChanged, required this.themeMode})
      : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;
  String? _errorMessage;

  void _login() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() => _isLoading = false);
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = widget.themeMode == ThemeMode.dark;
    final accent = isDark ? Colors.blueGrey[200] : Colors.blueGrey[700];
    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF111214) : const Color(0xFFF5F6FA),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Switch de tema y explicación arriba
                Card(
                  color: isDark ? Colors.black.withOpacity(0.8) : Colors.white,
                  elevation: 18,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 20),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.wb_sunny_outlined,
                                color: accent, size: 28),
                            const SizedBox(width: 8),
                            Switch.adaptive(
                              value: isDark,
                              activeColor: accent,
                              inactiveThumbColor: accent,
                              onChanged: (value) {
                                widget.onThemeModeChanged(
                                    value ? ThemeMode.dark : ThemeMode.light);
                              },
                            ),
                            const SizedBox(width: 8),
                            Icon(Icons.nightlight_round,
                                color: accent, size: 28),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isDark ? 'Modo Oscuro' : 'Modo Claro',
                          style: TextStyle(
                            color: accent,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Montserrat',
                            letterSpacing: 1.1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Cambia entre modo claro y oscuro para personalizar tu experiencia.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black54,
                            fontSize: 14,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Card(
                  color: isDark ? Colors.black.withOpacity(0.95) : Colors.white,
                  elevation: 18,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: isDark
                                  ? [
                                      theme.colorScheme.primary,
                                      theme.colorScheme.secondary
                                    ]
                                  : [
                                      theme.colorScheme.secondary,
                                      theme.colorScheme.primary
                                    ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              Icon(Icons.lock_outline,
                                  size: 48, color: theme.colorScheme.onPrimary),
                              const SizedBox(height: 16),
                              Text(
                                'Inicia sesión',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  fontFamily: 'Montserrat',
                                  color: theme.colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Accede a tu cuenta para continuar',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontFamily: 'Montserrat',
                                  color: theme.colorScheme.onPrimary
                                      .withOpacity(0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _emailController,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  fontFamily: 'Montserrat',
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: isDark
                                      ? Colors.white.withOpacity(0.08)
                                      : Colors.grey[100],
                                  labelText: 'Correo electrónico',
                                  labelStyle: TextStyle(
                                    color: isDark
                                        ? Colors.white70
                                        : Colors.black54,
                                    fontFamily: 'Montserrat',
                                  ),
                                  prefixIcon: Icon(Icons.email_outlined,
                                      color: theme.colorScheme.primary),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16)),
                                ),
                                validator: (value) =>
                                    value == null || value.isEmpty
                                        ? 'Campo requerido'
                                        : null,
                              ),
                              const SizedBox(height: 16),
                              TextFormField(
                                controller: _passwordController,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  fontFamily: 'Montserrat',
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: isDark
                                      ? Colors.white.withOpacity(0.08)
                                      : Colors.grey[100],
                                  labelText: 'Contraseña',
                                  labelStyle: TextStyle(
                                    color: isDark
                                        ? Colors.white70
                                        : Colors.black54,
                                    fontFamily: 'Montserrat',
                                  ),
                                  prefixIcon: Icon(Icons.lock_outline,
                                      color: theme.colorScheme.primary),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16)),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color: theme.colorScheme.primary),
                                    onPressed: () => setState(() =>
                                        _obscurePassword = !_obscurePassword),
                                  ),
                                ),
                                obscureText: _obscurePassword,
                                validator: (value) =>
                                    value == null || value.isEmpty
                                        ? 'Campo requerido'
                                        : null,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.colorScheme.primary,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)),
                              elevation: 2,
                            ),
                            onPressed: _isLoading
                                ? null
                                : () {
                                    if (_formKey.currentState?.validate() ??
                                        false) {
                                      _login();
                                    }
                                  },
                            child: _isLoading
                                ? const CircularProgressIndicator()
                                : Text(
                                    'Iniciar sesión',
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      fontFamily: 'Montserrat',
                                      color: theme.colorScheme.onPrimary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/register'),
                          child: Text(
                            '¿No tienes cuenta? Regístrate',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontFamily: 'Montserrat',
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
