import 'package:flutter/material.dart';
import 'custom_drawer.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: const CustomDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSettingItem(
            Icons.notifications,
            'Notifikasi',
            'Kelola notifikasi aplikasi',
          ),
          _buildSettingItem(
            Icons.security,
            'Privasi & Keamanan',
            'Pengaturan privasi Anda',
          ),
          _buildSettingItem(
            Icons.language,
            'Bahasa',
            'Pilih bahasa aplikasi',
          ),
          _buildSettingItem(
            Icons.dark_mode,
            'Tema',
            'Ubah tampilan aplikasi',
          ),
          _buildSettingItem(
            Icons.help,
            'Bantuan & Dukungan',
            'Pusat bantuan pengguna',
          ),
          _buildSettingItem(
            Icons.info,
            'Tentang Aplikasi',
            'Versi dan informasi aplikasi',
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(IconData icon, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.deepPurple.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.deepPurple),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}