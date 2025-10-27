import 'package:get/get.dart';

import '../model/app_model.dart';
import '../model/personal_info.dart';

class PortfolioController extends GetxController {
  final selectedIndex = 0.obs;

  final personalInfo = PersonalInfo(
    name: "Muhammad Ammar Chaudhry",
    title: "Flutter Developer",
    bio: "Passionate Flutter developer with expertise in creating beautiful and functional mobile applications. Specialized in Dart and Flutter with a focus on clean architecture and user experience.",
    email: "muhammadammarchaudhry1@gmail.com",
    github: "https://github.com/ammarchaudhry5",
    phone: "https://wa.link/cqmv9p",
    linkedin: "https://www.linkedin.com/in/ammar-chaudhry-75b434230/",
    profileImage: "assets/pngs/WhatsApp Image 2025-10-27 at 19.00.50_cfaa74d9.jpg",
  );

  final apps = <AppModel>[
    AppModel(
      name: "Meet Higher Freque",
      description: "The Glide App was developed using the Glide no-code platform, which transforms Google Sheets data into fully functional Mobile and Web Applications. The project focused on creating a high-performance, data-driven interface with smooth navigation and real-time synchronization. It allowed efficient app prototyping, user data management, and UI customization — all without writing code, achieving high scalability and quick deployment.",
      icon: "assets/pngs/WhatsApp Image 2025-07-26 at 16.09.09_090a5c97.jpg",
      downloadUrl: "https://meet-higher-freque1.glide.page",
      features: [
        "Dynamic Data Sync",
        "Customizable UI Components",
        "No-Code Development",
        "Event Based App"
      ],
      version: "Success",
      releaseDate: "08-October 2025",
    ),
    AppModel(
      name: "QC-Qaida App",
      description: "I developed a QC Qaida App, an interactive learning tool designed to help users learn Arabic letters, Quranic pronunciation, and basic reading skills. The app enables users to tap on each Arabic letter or word to hear its correct pronunciation, making it easy for beginners to understand and practice Tajweed and phonetics. With its user-friendly interface and clear audio, the app provides an engaging way to start the journey of learning to read the Qur’an accurately.",
      icon: "assets/pngs/flutter img.png",
      downloadUrl: "https://we.tl/t-oOFkVwyxW3",
      features: [
        "Interactive Arabic Learning",
        "Audio Pronunciation Guide",
        "Progressive Learning Levels",
        "Offline support"
      ],
      version: "under development",
      releaseDate: "present",
    ),
    AppModel(
      name: "King Manor",
      description: "The King Manor App is a property management and hospitality application designed to streamline the booking, management, and communication process between guests and property administrators. It provides an elegant interface for users to browse rooms, check availability, and manage reservations, ensuring a smooth and modern experience for both residents and management.",
      icon: "assets/pngs/kingManor.png",
      downloadUrl: "https://drive.google.com/your-app-link-2",
      features: [
        "App localisation",
        "Room Booking & Availability",
      ],
      version: "...",
      releaseDate: "August 2025",
    ),
    AppModel(
      name: "Alwaton Cool",
      description: "The Alwaton Cool App is a refrigeration maintenance management system designed to streamline operations for a large-scale service company. Developed in Flutter with a robust role-based architecture, the app efficiently connects customers, technicians, and management teams through a unified platform. It supports real-time maintenance tracking, task assignment, and performance monitoring across multiple organizational levels.",
      icon: "assets/pngs/alwaton-cool.png",
      downloadUrl: "https://we.tl/t-6FjPn4UF3w",
      features: [
        "Multi-Role Access System",
        "Real-Time Maintenance Tracking",
        "Role-Based Task Management",
        "Centralized Admin Control"
      ],
      version: "Success",
      releaseDate: "June 2025",
    ),
    AppModel(
      name: "Yoopii",
      description: "The Yoopii App is a modern social media platform (Combination of DARAZ & TIKTOK) where users can create and share interactive posts with custom music, videos, images, sale, purchase, E-Stores. It also supports real-time audio and video calls, making communication more engaging and personal.",
      icon: "assets/pngs/yoopii.png",
      downloadUrl: "https://drive.google.com/your-app-link-3",
      features: [
        "Custom Media Post",
        "Social Interactions",
        "Dynamic Feed",
        "Sales/Purchase"
      ],
      version: "Under Development",
      releaseDate: "Present",
    ),
    AppModel(
      name: "Cooklkeme",
      description: "It provides a seamless and visually rich experience for users to explore, share, and learn cooking recipes through text, images, and short-form videos. The app integrates real-time data synchronization and smooth media playback, delivering an engaging social experience for food enthusiasts.",
      icon: "assets/pngs/Group 1171274952.png",
      downloadUrl: "https://play.google.com/store/apps/details?id=com.elevatingfreely.cooklikeme",
      features: [
        "Media Integration",
        "Real-Time Updates",
        "Flutter Cross-Platform Development",
        "Community Interaction"
      ],
      version: "Success",
      releaseDate: "Available on App/Play Store",
    ),
  ].obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }
}