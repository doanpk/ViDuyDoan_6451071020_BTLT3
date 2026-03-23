import 'package:flutter/material.dart';
import '../utils/constants.dart';

class PointerTracker extends StatefulWidget {
  const PointerTracker({super.key});

  @override
  State<PointerTracker> createState() => _PointerTrackerState();
}

class _PointerTrackerState extends State<PointerTracker> {
  // Biến lưu trữ chuỗi hiển thị tọa độ
  String _coordinates = AppConstants.defaultCoords;

  // Hàm dùng chung để cập nhật tọa độ khi chạm hoặc di chuyển
  void _updateLocation(PointerEvent details) {
    setState(() {
      // localPosition lấy tọa độ x, y tương đối so với Container
      // toStringAsFixed(2) giúp làm tròn lấy 2 chữ số thập phân cho gọn
      double x = details.localPosition.dx;
      double y = details.localPosition.dy;
      _coordinates = 'X: ${x.toStringAsFixed(2)}, Y: ${y.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Hiển thị tọa độ
        Text(
          _coordinates,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
        const SizedBox(height: 30),

        // Widget Listener bao bọc Container
        Listener(
          onPointerDown: _updateLocation, // Khi bắt đầu chạm ngón tay xuống
          onPointerMove: _updateLocation, // Khi di chuyển ngón tay
          onPointerUp: (details) {
            // Khi nhấc ngón tay lên
            setState(() {
              _coordinates = AppConstants.defaultCoords; // Reset lại text
            });
          },
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.teal.shade100,
              border: Border.all(color: Colors.teal, width: 2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text(
                'Khu vực chạm',
                style: TextStyle(fontSize: 18, color: Colors.teal),
              ),
            ),
          ),
        ),
        const SizedBox(height: 25),
        Text(AppConstants.mssv, style: TextStyle(fontSize: 23)),
      ],
    );
  }
}
