import 'package:flutter/material.dart';

class TourVerificationPage extends StatelessWidget {
  const TourVerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verification')),
      body: const Center(child: Text('Upload documents and verify (placeholder)')),
    );
  }
}
