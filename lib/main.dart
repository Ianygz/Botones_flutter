import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: BotonPersonalizado(
            texto: 'BOTON',
            onPressed: null, 
          ),
        ),
      ),
    );
  }
}

class BotonPersonalizado extends StatelessWidget{
  final String texto;
  final VoidCallback? onPressed;

  const BotonPersonalizado({
    super.key,
    required this.texto,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 248, 213, 13),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: const Color.fromARGB(255, 58, 49, 0), width:2, 
          ),

          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 26, 24, 24).withOpacity(0.2),
              offset: const Offset(0, 4),
              blurRadius: 6,
            ),
          ],
        ),
        child: Text(
          texto,
          style: const TextStyle(
            color: Color.fromARGB(255, 9, 87, 6),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
     ),
   );
 }
}