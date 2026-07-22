import 'package:flutter/material.dart';
import 'package:gppdrawer/register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            /// วงกลมด้านบนซ้าย
            Positioned(
              top: -90,
              left: -90,
              child: Container(
                width: 220,
                height: 220,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xffDCCFFF), Color(0xffD7ECFF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),

            /// วงกลมล่างขวา
            Positioned(
              bottom: -90,
              right: -90,
              child: Container(
                width: 220,
                height: 220,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffEADAFD),
                ),
              ),
            ),

            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Column(
                  children: [
                    const SizedBox(height: 140),

                    /// โลโก้
                    Image.asset("assets/images/garlic_logo.png", width: 160),

                    const SizedBox(height: 20),

                    const Text(
                      "กระเทียมศรีสะเกษ",
                      style: TextStyle(
                        fontSize: 30,
                        color: Color.fromARGB(255, 171, 29, 136),
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 131, 26, 80),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Text(
                        "ลงชื่อเข้าใช้งานเพื่อจัดการร้านและสินค้า",
                        style: TextStyle(color: Colors.white, fontSize: 17),
                      ),
                    ),

                    const SizedBox(height: 55),

                    /// Username
                    TextField(
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xffECECEF),
                        hintText: "ชื่อบัญชี/อีเมล",
                        hintStyle: const TextStyle(
                          fontSize: 20,
                          color: Colors.black54,
                        ),
                        prefixIcon: const Icon(
                          Icons.person,
                          color: Color.fromARGB(255, 171, 29, 136),
                          size: 35,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(35),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 25,
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    /// Password
                    TextField(
                      obscureText: hidePassword,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xffECECEF),
                        hintText: "รหัสผ่าน",
                        hintStyle: const TextStyle(
                          fontSize: 20,
                          color: Colors.black54,
                        ),
                        prefixIcon: const Icon(
                          Icons.lock,
                          color: Color.fromARGB(255, 171, 29, 136),
                          size: 35,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: const Color.fromARGB(255, 171, 29, 136),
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
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 25,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// Login Button
                    SizedBox(
                      width: double.infinity,
                      height: 65,
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "เข้าสู่ระบบสำเร็จ!",
                                style: TextStyle(fontSize: 18),
                              ),
                              backgroundColor: Color.fromARGB(255, 171, 29, 136),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 171, 29, 136),
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(35),
                          ),
                        ),
                        child: const Text(
                          "เข้าสู่ระบบ",
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 35),

                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text("ลืมรหัสผ่าน"),
                            content: const Text("ระบบจะส่งลิงก์กู้คืนรหัสผ่านไปยังอีเมลของคุณ"),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("ตกลง"),
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Text(
                        "ลืมรหัสผ่าน ? รีเซ็ตรหัสผ่าน",
                        style: TextStyle(
                          color: Color.fromARGB(255, 211, 17, 56),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "ยังไม่มีบัญชี ? สร้างบัญชีเพื่อเข้าใช้งาน",
                        style: TextStyle(
                          color: Color.fromARGB(255, 211, 47, 170),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
