import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/pointer_tracker.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        // Gọi Widget theo dõi tọa độ
        child: PointerTracker(),
      ),
    );
  }
}
