import 'package:flutter/material.dart';
import 'package:inspolook/pages/gallery_page.dart';
import 'package:inspolook/pages/saved_page.dart';
import 'package:inspolook/pages/background_widget.dart';
import 'package:inspolook/pages/login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static List<String> savedImages = [];

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'title': 'Customização',
        'color': const Color(0xFFB983FF),
        'images': [
          "custom1.png","custom2.png","custom3.png","custom4.png","custom5.png",
          "custom6.png","custom7.png","custom8.png","custom9.png","custom10.png",
        ],
      },
      {
        'title': 'Looks completos',
        'color': const Color(0xFF9B59B6),
        'images': [
          "look1.png","look2.png","look3.png","look4.png","look5.png",
          "look6.png","look7.png","look8.png","look9.png","look10.png",
        ],
      },
      {
        'title': 'Maquiagem',
        'color': const Color(0xFF6C3483),
        'images': [
          "makeup1.png","makeup2.png","makeup3.png","makeup4.png","makeup5.png",
          "makeup6.png","makeup7.png","makeup8.png","makeup9.png","makeup10.png",
        ],
      },
      {
        'title': 'Meus itens salvos',
        'color': const Color.fromARGB(255, 57, 255, 7),
        'images': savedImages,
      },
    ];

    return Scaffold(
      body: BackgroundWidget(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                        );
                      },
                      child: const Text(
                        '❌ Sair',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: categories.map((category) {
                      final color = category['color'] as Color;
                      final title = category['title'] as String;

                      return GestureDetector(
                        onTap: () {
                          if (title == 'Meus itens salvos') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const SavedPage()),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => GalleryPage(
                                  title: title,
                                  images: (category['images'] as List)
                                      .map((e) => e as String)
                                      .toList(),
                                ),
                              ),
                            );
                          }
                        },
                        child: Container(
                          width: double.infinity,
                          height: 100,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: color, width: 2),
                            gradient: LinearGradient(
                              colors: [
                                color.withOpacity(0.45),
                                const Color(0xFF2B0057),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                '★',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 57, 255, 7),
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}