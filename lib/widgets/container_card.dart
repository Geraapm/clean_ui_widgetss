import 'package:flutter/material.dart';
import 'package:clean_ui_widgetss/views/detail_view.dart';

class ContainerCard extends StatelessWidget {
  final String path;
  final String title;
  final String description;
  final bool inRowReverse;

  const ContainerCard({
    super.key,
    required this.path,
    required this.title,
    required this.description,
    this.inRowReverse = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () {
        // Lógica de navegación aquí
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.pinkAccent.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          textDirection: inRowReverse ? TextDirection.rtl : TextDirection.ltr,
          children: [
            // Lado de la Imagen
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                path,
                width: screenWidth * 0.45,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => 
                  Container(
                    width: screenWidth * 0.45, 
                    height: 120, 
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported),
                  ),
              ),
            ),
            // Lado del Texto
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title, 
                      style: const TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: 16
                      )
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}