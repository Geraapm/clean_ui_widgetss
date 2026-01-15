import 'package:flutter/material.dart';
import 'package:clean_ui_widgetss/widgets/container_card.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea( 
          child: Column(
            children: const [
              ContainerCard(
                path: 'assets/img/melody.jpeg',
                title: 'My Melody',
                description: 'Personaje tierno de Sanrio.',
                inRowReverse: false,
              ),
              ContainerCard(
                path: 'assets/img/melokity.jpeg',
                title: 'Kuromi',
                description: 'La rival de My Melody.',
                inRowReverse: true, 
              ),
            ],
          ),
        ),
      ),
    );
  }
}