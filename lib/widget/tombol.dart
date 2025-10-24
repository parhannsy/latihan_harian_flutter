import 'package:flutter/material.dart';
import 'package:latihan_harian/widget/baris.dart';
import 'package:latihan_harian/widget/kolom.dart';
import 'package:latihan_harian/widget/form.dart';

class TombolMenu extends StatelessWidget {
  const TombolMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildButton(
          context,
          label: "Latihan membuat baris",
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const tesBaris()),
            );
          },
        ),

        const SizedBox(height: 20),

        _buildButton(
          context,
          label: "Latihan membuat kolom",
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const tesKolom()),
            );
          },
        ),

        const SizedBox(height: 20),

        _buildButton(
          context,
          label: "Latihan membuat form sederhana",
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TesForm()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildButton(
    BuildContext context, {
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue[600],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 20),
          elevation: 4,
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
