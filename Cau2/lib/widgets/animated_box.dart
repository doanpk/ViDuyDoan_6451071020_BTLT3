import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AnimatedBox extends StatefulWidget {
  const AnimatedBox({super.key});

  @override
  State<AnimatedBox> createState() => _AnimatedBoxState();
}

class _AnimatedBoxState extends State<AnimatedBox> {
  // Trạng thái lưu màu hiện tại
  bool _isBlue = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Bắt sự kiện double tap
      onDoubleTap: () {
        setState(() {
          _isBlue = !_isBlue; // Đảo trạng thái màu
        });
      },
      child: AnimatedContainer(
        // Các thuộc tính bắt buộc của AnimatedContainer
        duration: const Duration(milliseconds: AppConstants.animationDurationMs),
        curve: Curves.easeInOut,
        
        // Các thuộc tính UI
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: _isBlue ? Colors.blue : Colors.red,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        
        // Nội dung chữ bên trong
        child: Center(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: AppConstants.animationDurationMs),
            curve: Curves.easeInOut,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            child: Text(
              _isBlue ? 'BLUE' : 'RED',
            ),
          ),
        ),
      ),
    );
  }
}