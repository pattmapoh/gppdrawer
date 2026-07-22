import 'package:flutter/material.dart';
import 'package:gppdrawer/gpp_drawer_wrapper.dart';
import 'package:gppdrawer/profile_page.dart';
import 'package:gppdrawer/login_page.dart';
import 'package:gppdrawer/register_page.dart';
import 'package:gppdrawer/register_account_page.dart';

class GppDrawer extends StatelessWidget {
  const GppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Drawer Header
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 211, 150, 196),
                  Color.fromARGB(255, 196, 60, 180),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            currentAccountPicture: Container(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 205, 101, 182),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(4),
              child: ClipOval(
                child: Image.asset(
                  "assets/images/garlic_logo.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),
            accountName: const Text(
              "กระเทียมศรีสะเกษ",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 201, 89, 158),
              ),
            ),
            accountEmail: const Text(
              "Volcanic Durian Merchant",
              style: TextStyle(
                color: Color.fromARGB(179, 213, 89, 188),
                fontSize: 14,
              ),
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  icon: Icons.home_outlined,
                  title: 'หน้าแรก',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const GppDrawerWrapper(child: ProfilePage()),
                      ),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.login_outlined,
                  title: 'เข้าสู่ระบบ',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const GppDrawerWrapper(child: LoginPage()),
                      ),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.app_registration_outlined,
                  title: 'ลงทะเบียนผู้ประกอบการ',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const GppDrawerWrapper(child: RegisterPage()),
                      ),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.manage_accounts_outlined,
                  title: 'สร้างบัญชีผู้ใช้งาน',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            GppDrawerWrapper(child: const RegisterAccountPage()),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          // Footer version info
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text("เวอร์ชัน 1.0.0", style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: const Color.fromARGB(255, 201, 22, 189),
        size: 28,
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
      horizontalTitleGap: 10,
    );
  }
}
