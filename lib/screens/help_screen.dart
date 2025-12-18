import 'package:blazeai/themes/color.dart';
import 'package:blazeai/themes/fonts.dart';
import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkpurple,
      appBar: AppBar(
        title: Text('Help Center', style: UIFonts.hLightPink),
        backgroundColor: AppColors.purple,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.lightPink),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          _buildHelpSection(
            icon: Icons.app_registration_sharp,
            title: 'Panduan Aplikasi',
            content:
                'Aplikasi ini dirancang untuk memantau kondisi lingkungan rumah Anda secara real-time. '
                'Anda dapat melihat suhu, kelembaban, serta tingkat asap. '
                'Jika terdeteksi api atau tingkat asap berbahaya, aplikasi akan mengirimkan notifikasi peringatan.',
          ),
          const SizedBox(height: 20),
          _buildHelpSection(
            icon: Icons.developer_board,
            title: 'Panduan Alat',
            content:
                'Pastikan alat sensor terhubung ke sumber daya dan memiliki koneksi internet yang stabil. '
                'Letakkan sensor di area yang strategis untuk deteksi yang optimal, jauh dari jangkauan anak-anak dan hewan peliharaan. '
                'Hindari menempatkan sensor di dekat sumber panas atau uap yang tidak relevan (seperti di atas kompor atau di kamar mandi) untuk menghindari alarm palsu.',
          ),
        ],
      ),
    );
  }

  Widget _buildHelpSection(
      {required IconData icon,
      required String title,
      required String content}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.lightPink.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.lightPink, size: 24),
              const SizedBox(width: 10),
              Text(title, style: UIFonts.hLightPink),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: UIFonts.tLightPink.copyWith(height: 1.5),
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    );
  }
} 