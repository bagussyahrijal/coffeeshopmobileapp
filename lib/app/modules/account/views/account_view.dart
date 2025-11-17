import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_theme.dart';
import '../controllers/account_controller.dart';
import '../../../theme/theme_controller.dart';

class AccountView extends GetView<AccountController> {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Akun')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.cream,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
            ),
            child: Row(children: const [
              CircleAvatar(
                radius: 36,
                backgroundImage:
                    NetworkImage('https://i.pravatar.cc/150?img=3'),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nadhifa Fairuz',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18)),
                      SizedBox(height: 4),
                      Text('Member CoffeeShop',
                          style: TextStyle(color: Colors.black54)),
                    ]),
              ),
            ]),
          ),
          const SizedBox(height: 20),
          Card(
            child: Column(children: [
              const ListTile(
                  leading: Icon(Icons.history),
                  title: Text('Riwayat Pesanan'),
                  trailing: Icon(Icons.chevron_right)),
              const Divider(height: 1),
              const ListTile(
                  leading: Icon(Icons.location_on),
                  title: Text('Alamat Pengantaran'),
                  trailing: Icon(Icons.chevron_right)),
              const Divider(height: 1),
              const ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Keluar'),
                  trailing: Icon(Icons.chevron_right)),
              Obx(() => ListTile(
                leading: Icon(themeController.isDark.value ? Icons.dark_mode : Icons.light_mode),
                title: Text('Ganti Tema (${themeController.isDark.value ? "Gelap" : "Terang"})'),
                trailing: Switch(
                  value: themeController.isDark.value,
                  onChanged: (val) => themeController.toggleTheme(),
                ),
              )),
            ]),
          ),
        ]),
      ),
    );
  }
}
