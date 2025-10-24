import 'package:flutter/material.dart';
import 'package:latihan_harian/widget/tombol.dart';

class LatihanPositioning extends StatelessWidget {
  const LatihanPositioning({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Latihan positioning widget di flutter",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue[800],
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Center(
          child: TombolMenu(), 
        ),
      ),
    );
  }
}
