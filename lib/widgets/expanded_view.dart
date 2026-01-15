import 'package:flutter/material.dart';
class ExpandedView extends StatelessWidget {
  const ExpandedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      body: SizedBox(
        height: double.infinity,
        width: double.infinity, 
        child: Column(
          children: [
            Flexible(
              child: Container(
                color: const Color.fromARGB(255, 255, 182, 193),
              ),
            ),
            Expanded(
              child: Container(
                color: const Color.fromARGB(255, 211, 137, 214),
              ),
            ),
          ],
        ),
      ),
    );
  }
}