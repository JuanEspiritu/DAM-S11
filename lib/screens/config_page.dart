import 'package:flutter/material.dart';

class ConfigPage extends StatelessWidget {
  const ConfigPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ThemeData localTheme = Theme.of(context).copyWith(
      colorScheme: Theme.of(context).colorScheme.copyWith(
            primary: Colors.green,
            secondary: Colors.orange,
          ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.green,
      ),
    );
    return Theme(
      data: localTheme,
      child: Scaffold(
        appBar: AppBar(title: const Text('Config Page')),
        body: Center(
          child: Text(
            'Este es un tema local diferente',
            style: TextStyle(color: Theme.of(context).colorScheme.secondary),
          ),
        ),
      ),
    );
  }
}
