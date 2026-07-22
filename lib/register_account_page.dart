import 'package:flutter/material.dart';

class RegisterAccountPage extends StatefulWidget {
  const RegisterAccountPage({super.key});

  @override
  State<RegisterAccountPage> createState() => _RegisterAccountPageState();
}

class _RegisterAccountPageState extends State<RegisterAccountPage> {
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            /// วงกลมบนซ้าย
            Positioned(
              top: -90,
              left: -90,
              child: Container(
                width: 220,
                height: 220,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffF5C8D2),
                ),
              ),
            ),

            /// วงกลมล่างซ้าย
            Positioned(
              bottom: -80,
              left: -80,
              child: Container(
                width: 180,
                height: 180,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffEFE3FC),
                ),
              ),
            ),

            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    const SizedBox(height: 60),

                    const Text(
                      "สร้างบัญชีผู้ประกอบการ",
                      style: TextStyle(
                        color: Color.fromARGB(255, 157, 100, 165),
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 180),

                    const Text(
                      "สำหรับสร้างบัญชีผู้ใช้งาน",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 25),

                    buildEmailField(),

                    const SizedBox(height: 22),

                    buildPasswordField(),

                    const SizedBox(height: 22),

                    buildConfirmPasswordField(),

                    const SizedBox(height: 40),

                    SizedBox(
                      width: double.infinity,
                      height: 70,
                      child: ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("ลงทะเบียนสำเร็จ"),
                              content: const Text("สร้างบัญชีผู้ประกอบการของคุณเรียบร้อยแล้ว"),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context); // Close dialog
                                    Navigator.popUntil(context, (route) => route.isFirst); // Go back to Welcome Page
                                  },
                                  child: const Text("ตกลง"),
                                ),
                              ],
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 147, 84, 130),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(35),
                          ),
                        ),
                        child: const Text(
                          "ดำเนินการต่อ",
                          style: TextStyle(
                            fontSize: 26,
                            color: Color.fromARGB(255, 148, 39, 116),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 320),

                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "มีบัญชีอยู่แล้ว? เข้าสู่ระบบ",
                        style: TextStyle(
                          color: Color.fromARGB(255, 170, 92, 154),
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildEmailField() {
    return TextField(
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 151, 19, 131),
        hintText: "อีเมล",
        hintStyle: const TextStyle(fontSize: 20, color: Colors.black54),
        prefixIcon: const Icon(Icons.email, color: Color.fromARGB(255, 120, 26, 100), size: 34),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(35),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 24),
      ),
    );
  }

  Widget buildPasswordField() {
    return TextField(
      obscureText: hidePassword,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 180, 28, 177),
        hintText: "รหัสผ่าน",
        hintStyle: const TextStyle(fontSize: 20, color: Colors.black54),
        prefixIcon: const Icon(Icons.lock, color: Color.fromARGB(255, 120, 26, 100), size: 34),
        suffixIcon: IconButton(
          icon: Icon(
            hidePassword ? Icons.visibility : Icons.visibility_off,
            color: const Color.fromARGB(255, 110, 26, 111),
          ),
          onPressed: () {
            setState(() {
              hidePassword = !hidePassword;
            });
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(35),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 24),
      ),
    );
  }

  Widget buildConfirmPasswordField() {
    return TextField(
      obscureText: hideConfirmPassword,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 180, 28, 177),
        hintText: "ยืนยันรหัสผ่าน",
        hintStyle: const TextStyle(fontSize: 20, color: Colors.black54),
        prefixIcon: const Icon(Icons.lock, color: Color.fromARGB(255, 120, 26, 100), size: 34),
        suffixIcon: IconButton(
          icon: Icon(
            hideConfirmPassword ? Icons.visibility : Icons.visibility_off,
            color: const Color.fromARGB(255, 110, 26, 111),
          ),
          onPressed: () {
            setState(() {
              hideConfirmPassword = !hideConfirmPassword;
            });
          },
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
