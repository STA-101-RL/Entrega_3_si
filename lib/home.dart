import 'package:flutter/material.dart';
import 'widgets/custom_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 95, 56, 150),
      body: Center(
        child: SingleChildScrollView( 
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Rocket League Fandom",
                style: TextStyle(
                  color: Color.fromARGB(255, 215, 215, 215),
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Futura Bold Italica',
                ),
              ),
              const SizedBox(height: 16),

              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600), 
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20), 
                  child: Text(
                    "A pesar que Rocket League se ha manejado como un juego del montón, Rocket League es un juego altamente competitivo, en el que desafías tus mecánicas y tus habilidades contra otros jugadores a través del mundo. ¿Quiees aprender a dejar tu huella en este E-Sport?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color.fromARGB(179, 255, 255, 255),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Image.asset(
                "assets/Rocket_League_logo.png", 
                height: 200,
              ),
              const SizedBox(height: 24),
              const Text(
                "Recibe más información",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color.fromARGB(179, 255, 255, 255),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
 
              //////// Botón personalizado////////
              CustomButton(
                text: "MÁS INFO",
                color: Colors.red,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Redirigiendo...")),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
