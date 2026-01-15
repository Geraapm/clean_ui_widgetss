import 'package:flutter/material.dart';

class DetailView extends StatelessWidget{
  final String assetName;
  const DetailView ({super.key, required this.assetName});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title:  const Text('Detail View')),
        body: Center(
        child: Image(fit: BoxFit.fitHeight, image: AssetImage(assetName)),
        ),
      );
    
  }
}