import 'package:blazeai/screens/help_screen.dart';
import 'package:blazeai/services/settings_service.dart';
import 'package:blazeai/themes/color.dart';
import 'package:blazeai/themes/fonts.dart';
import 'package:flutter/material.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  bool _notificationsEnabled = true;
  final SettingsService _settingsService = SettingsService();

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() async {
    final isEnabled = await _settingsService.getNotificationsEnabled();
    if (mounted) {
      setState(() {
        _notificationsEnabled = isEnabled;
      });
    }
  }

  void _onNotificationChanged(bool value) {
    setState(() {
      _notificationsEnabled = value;
    });
    _settingsService.setNotificationsEnabled(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkpurple,
      appBar: AppBar(
        title: Text('My Profile', style: UIFonts.hLightPink),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.lightPink),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          _buildProfileHeader(),
          const SizedBox(height: 30),
          _buildSettingsMenu(),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [AppColors.purple, AppColors.purple.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.purple.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.lightPink,
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/profile.jpg',
                height: 100,
                width: 100,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Text('Sintia Tri Apriani', style: UIFonts.hLightPink),
          const SizedBox(height: 5),
          Text('NPM: 27124009', style: UIFonts.tLightPink),
        ],
      ),
    );
  }

  Widget _buildSettingsMenu() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightPink.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          _buildMenuItem(
            icon: Icons.notifications_active_outlined,
            title: 'Notifications',
            trailing: Switch(
              value: _notificationsEnabled,
              onChanged: _onNotificationChanged,
              activeColor: AppColors.pink,
              activeTrackColor: AppColors.pink.withOpacity(0.5),
              inactiveThumbColor: Colors.grey,
              inactiveTrackColor: Colors.grey.withOpacity(0.5),
            ),
          ),
          const Divider(color: AppColors.purple, indent: 15, endIndent: 15, height: 1),
          _buildMenuItem(
            icon: Icons.help_outline_rounded,
            title: 'Help',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HelpScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.lightPink),
      title: Text(title, style: UIFonts.hsLightPink.copyWith(fontWeight: FontWeight.w500)),
      trailing: trailing ?? const Icon(Icons.arrow_forward_ios, color: AppColors.lightPink, size: 16),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
    );
  }
}

