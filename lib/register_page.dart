import 'package:flutter/material.dart';
import 'package:gppdrawer/register_account_page.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 205, 30, 97),
      body: SafeArea(
        child: Stack(
          children: [
            /// วงกลมมุมบนซ้าย
            Positioned(
              top: -90,
              left: -90,
              child: Container(
                width: 220,
                height: 220,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 197, 134, 149),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            /// วงกลมมุมล่างซ้าย
            Positioned(
              bottom: -80,
              left: -80,
              child: Container(
                width: 180,
                height: 180,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 218, 122, 146),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const SizedBox(height: 70),

                  const Text(
                    "สร้างบัญชีผู้ประกอบการ",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 197, 127, 165),
                    ),
                  ),

                  const SizedBox(height: 180),

                  buildTextField(hint: "ชื่อจริง", icon: Icons.person),

                  const SizedBox(height: 25),

                  buildTextField(hint: "นามสกุล", icon: Icons.person),

                  const SizedBox(height: 35),

                  SizedBox(
                    width: double.infinity,
                    height: 72,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterAccountPage(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 193, 130, 161),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(38),
                        ),
                      ),
                      child: const Text(
                        "ดำเนินการต่อ",
                        style: TextStyle(
                          color: Color.fromARGB(255, 193, 122, 155),
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "มีบัญชีอยู่แล้ว? เข้าสู่ระบบ",
                      style: TextStyle(
                        color: Color.fromARGB(255, 205, 142, 169),
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField({required String hint, required IconData icon}) {
    return TextField(
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 150, 107, 141),
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 20, color: Colors.black54),
        prefixIcon: Icon(
          icon,
          color: const Color.fromARGB(255, 206, 112, 145),
          size: 34,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(35),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 24),
      ),
    );
  }
}
