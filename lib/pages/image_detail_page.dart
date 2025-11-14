import 'package:flutter/material.dart';
import 'package:inspolook/pages/background_widget.dart';
import 'package:inspolook/pages/home_page.dart';

class ImageDetailPage extends StatelessWidget {
  final String imagePath;
  final String title;

  const ImageDetailPage({
    super.key,
    required this.imagePath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundWidget(
        backgroundImage: 'assets/images/fundo.png',
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        '⬅️ Voltar',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        if (!HomePage.savedImages.contains(imagePath)) {
                          HomePage.savedImages.add(imagePath);
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Imagem salva com sucesso!'),
                          ),
                        );
                      },
                      child: const Text(
                        '💾 Salvar',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: Image.asset(
                    'assets/images/$imagePath',
                    fit: BoxFit.contain,
                    width: double.infinity,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}