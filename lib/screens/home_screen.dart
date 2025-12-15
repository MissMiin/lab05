import 'package:flutter/material.dart';
import '../models/user_model.dart';

class HomeScreen extends StatelessWidget {
  final dynamic user;
  const HomeScreen({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    final userName = user is User ? user.name : 'Guest';
    final userEmail = user is User ? user.email : 'No email';
    final userPhone = user is User ? user.phone : 'No phone';

    return Scaffold(
      appBar: AppBar(
        title: const Text('หน้าหลัก'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(radius: 60, child: Icon(Icons.person, size: 60)),
              const SizedBox(height: 24),
              Text('ยินดีต้อนรับ!', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.person),
                        title: const Text('ชื่อ'),
                        subtitle: Text(userName),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.email),
                        title: const Text('อีเมล'),
                        subtitle: Text(userEmail),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.phone),
                        title: const Text('เบอร์โทร'),
                        subtitle: Text(userPhone),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    if (user is User) {
                      // ไปหน้าแก้ไข Profile และรอค่ากลับ
                      final updatedUser = await Navigator.pushNamed(
                          context, '/profile',
                          arguments: user) as User?;
                      if (updatedUser != null) {
                        // รีเฟรชหน้าหลักโดยเปลี่ยน route ใหม่
                        Navigator.pushReplacementNamed(context, '/home',
                            arguments: updatedUser);
                      }
                    }
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text('แก้ไขข้อมูลส่วนตัว'),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  icon: const Icon(Icons.logout),
                  label: const Text('ออกจากระบบ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('ยืนยันการออกจากระบบ'),
        content: const Text('คุณต้องการออกจากระบบใช่หรือไม่?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('ยกเลิก')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
            },
            child: const Text('ออกจากระบบ'),
          ),
        ],
      ),
    );
  }
}
