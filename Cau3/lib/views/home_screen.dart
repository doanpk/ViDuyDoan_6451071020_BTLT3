import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/long_press_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LongPressCard(),
            const SizedBox(height: 15),
            Text(AppConstants.MSSV, style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
