import 'package:flutter/material.dart';
import 'login.dart';
import '../config/default.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: clBackground,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 64),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset(
                  "assets/images/logo.png",
                  height: 250,
                ),
                const SizedBox(height: 32),
                Text(
                  "Wellcome to CYBERCLAW",
                  style: TextStyle(
                    color: Colors.amberAccent,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  "Họ tên: Nguyễn Vũ Anh Khôi\nMSSV: 21DH110901",
                  style: TextStyle(color: Colors.orange, fontSize: 20),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const Login()),
                    );
                  },
                  child: const Text(
                    "ẤN ĐỂ TIẾP TỤC",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ), 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amberAccent,
                    foregroundColor: Colors.black,
                    fixedSize: const Size(200, 90),
                    shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30), // Bo tròn nút giống ảnh gốc
                  ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
