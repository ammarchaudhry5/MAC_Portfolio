import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controller/portfolio_controller.dart';

class ContactSection extends StatelessWidget {
  final PortfolioController controller = Get.find();

  ContactSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 60,
            backgroundColor: const Color(0xFF3B82F6),
            backgroundImage: AssetImage('assets/pngs/WhatsApp Image 2025-10-27 at 19.00.50_cfaa74d9.jpg'),
            foregroundImage: AssetImage('assets/pngs/WhatsApp Image 2025-10-27 at 19.00.50_cfaa74d9.jpg'),
          ),
          const SizedBox(height: 20),
          const Text(
            "Get In Touch",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Feel free to reach out for collaborations or opportunities",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 40),
          _buildContactCard(
            Icons.email,
            "Email",
            controller.personalInfo.email,
            "mailto:${controller.personalInfo.email}",
          ),
          _buildContactCard(
            Icons.code,
            "GitHub",
            "View my repositories",
            controller.personalInfo.github,
          ),
          _buildContactCard(
            Icons.call,
            "WhatsApp",
            "Message/Callg me ",
            controller.personalInfo.phone,
          ),
          _buildContactCard(
            Icons.work,
            "LinkedIn",
            "Connect with me",
            controller.personalInfo.linkedin,
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(IconData icon, String title, String subtitle, String url) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1E3D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF3B82F6).withOpacity(0.3),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF3B82F6).withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF60A5FA)),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.white
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: Colors.white.withOpacity(0.6),
            fontSize: 14,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF60A5FA)),
        onTap: () => _launchUrl(url),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      Get.snackbar(
        "Error",
        "Could not open link",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}