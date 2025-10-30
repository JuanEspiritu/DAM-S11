import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final ThemeMode themeMode;
  const HomePage(
      {Key? key, required this.onThemeModeChanged, required this.themeMode})
      : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final isDark = widget.themeMode == ThemeMode.dark;
    final bgColor = isDark ? const Color(0xFF18191A) : const Color(0xFFF5F5F7);
    final textColor = isDark ? Colors.white : const Color(0xFF232323);
    final accent = isDark ? Colors.blueGrey[200] : Colors.blueGrey[700];
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Inicio',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w700,
            fontSize: 26,
            fontFamily: 'Montserrat',
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: accent),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Modo claro/oscuro arriba
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Text(
                isDark ? 'Modo Oscuro' : 'Modo Claro',
                style: TextStyle(
                  color: accent,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Montserrat',
                  letterSpacing: 1.1,
                ),
              ),
            ),
            // Switch y explicación en el centro
            Card(
              color: isDark ? Colors.black.withOpacity(0.8) : Colors.white,
              elevation: 18,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.wb_sunny_outlined, color: accent, size: 28),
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
                        Icon(Icons.nightlight_round, color: accent, size: 28),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Cambia entre modo claro y oscuro para personalizar tu experiencia.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black54,
                        fontSize: 15,
                        fontFamily: 'Montserrat',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Mensaje de bienvenida abajo
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.black.withOpacity(0.7)
                    : Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color:
                        isDark ? Colors.black26 : Colors.grey.withOpacity(0.15),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Text(
                '¡Bienvenido! Esta es la pantalla de inicio.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textColor.withOpacity(0.8),
                  fontSize: 16,
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
