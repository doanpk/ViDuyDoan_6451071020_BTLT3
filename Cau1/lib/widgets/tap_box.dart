import 'package:flutter/material.dart';
import '../utils/constants.dart';

class TapBox extends StatelessWidget {
  const TapBox({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Bắt sự kiện khi người dùng tap vào màn hình
      onTap: () {
        // Hiển thị SnackBar
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              AppConstants.tapMessage,
              style: TextStyle(fontSize: 22),
            ),
            duration: Duration(seconds: 2), // Tự động ẩn sau 2 giây
          ),
        );
      },
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          color: Colors.blueAccent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: Text(
            'Tap Me',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    );
  }
}