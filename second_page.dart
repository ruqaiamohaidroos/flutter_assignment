import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String data;

  SecondPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F0FF),
      appBar: AppBar(
        backgroundColor: Color(0xFFDCCBFF),
        title: Text("الصفحة الثانية", style: TextStyle(color: Colors.black)),
        elevation: 0,
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xFFEDE3FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            "القيمة الممررة: $data",
            style: TextStyle(fontSize: 22, color: Colors.black87),
          ),
        ),
      ),
    );
  }
}
