import 'package:flutter/material.dart';
import 'second_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController field1 = TextEditingController();
  TextEditingController field2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F0FF), // بنفسجي فاتح جداً
      appBar: AppBar(
        backgroundColor: Color(0xFFDCCBFF), // بنفسجي أغمق قليلاً
        title: Text("الصفحة الرئيسية", style: TextStyle(color: Colors.black)),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: field1,
              decoration: InputDecoration(
                filled: true,
                fillColor: Color(0xFFEDE3FF),
                labelText: "الحقل الأول",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: field2,
              decoration: InputDecoration(
                filled: true,
                fillColor: Color(0xFFEDE3FF),
                labelText: "الحقل الثاني",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFC8AFFF),
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: () {
                setState(() {
                  field2.text = field1.text;
                });
              },
              child: Text("نسخ النص", style: TextStyle(fontSize: 18)),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFB28DFF),
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SecondPage(data: field1.text),
                  ),
                );
              },
              child: Text("الانتقال للصفحة الثانية", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
