import 'package:flutter/material.dart';
import 'package:inspolook/pages/image_detail_page.dart';
import 'package:inspolook/pages/background_widget.dart';
import 'home_page.dart';

class SavedPage extends StatefulWidget {
  const SavedPage({super.key});

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  bool isEditing = false;
  Set<int> selectedIndices = {};

  @override
  Widget build(BuildContext context) {
    final savedImages = HomePage.savedImages;

    return Scaffold(
      body: BackgroundWidget(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        '🔙 Voltar',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                    Text(
                      'Meus Itens Salvos',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (savedImages.isNotEmpty)
                      TextButton(
                        onPressed: () {
                          setState(() {
                            isEditing = !isEditing;
                            if (!isEditing) selectedIndices.clear();
                          });
                        },
                        child: Text(
                          isEditing ? 'Cancelar' : 'Editar',
                          style: const TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      )
                    else
                      const SizedBox(width: 48),
                  ],
                ),
              ),
              Expanded(
                child: savedImages.isEmpty
                    ? const Center(
                        child: Text(
                          "Você ainda não salvou nenhuma imagem 🌙",
                          style: TextStyle(color: Colors.white54),
                        ),
                      )
                    : Column(
                        children: [
                          if (isEditing && selectedIndices.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    final toRemove = selectedIndices.toList()
                                      ..sort((b, a) => a.compareTo(b));
                                    for (var index in toRemove) {
                                      HomePage.savedImages.removeAt(index);
                                    }
                                    selectedIndices.clear();
                                    isEditing = false;
                                  });
                                },
                                child: const Text(
                                  'Remover selecionadas',
                                  style: TextStyle(color: Colors.redAccent, fontSize: 16),
                                ),
                              ),
                            ),
                          Expanded(
                            child: GridView.builder(
                              padding: const EdgeInsets.all(16),
                              itemCount: savedImages.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 16,
                                crossAxisSpacing: 16,
                                childAspectRatio: 0.8,
                              ),
                              itemBuilder: (context, index) {
                                final imageName = savedImages[index];
                                final isSelected = selectedIndices.contains(index);

                                return GestureDetector(
                                  onTap: () {
                                    if (isEditing) {
                                      setState(() {
                                        if (isSelected) {
                                          selectedIndices.remove(index);
                                        } else {
                                          selectedIndices.add(index);
                                        }
                                      });
                                    } else {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => ImageDetailPage(
                                            imagePath: imageName,
                                            title: 'Meus Itens Salvos',
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  child: Stack(
                                    children: [
                                      Card(
                                        color: Colors.white.withOpacity(0.03),
                                        elevation: 4,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: Column(
                                          children: [
                                            Expanded(
                                              child: ClipRRect(
                                                borderRadius: const BorderRadius.vertical(
                                                    top: Radius.circular(16)),
                                                child: Image.asset(
                                                  'assets/images/$imageName',
                                                  fit: BoxFit.cover,
                                                  width: double.infinity,
                                                  errorBuilder:
                                                      (context, error, stackTrace) {
                                                    return Container(
                                                      color: Colors.grey[850],
                                                      child: const Center(
                                                        child: Icon(Icons.broken_image,
                                                            color: Colors.white38,
                                                            size: 48),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Text(
                                                'Inspo ${index + 1}',
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (isEditing)
                                        Positioned(
                                          top: 8,
                                          right: 8,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: isSelected
                                                  ? Colors.blueAccent
                                                  : Colors.white54,
                                            ),
                                            child: const Padding(
                                              padding: EdgeInsets.all(4.0),
                                              child: Icon(
                                                Icons.check,
                                                size: 20,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
