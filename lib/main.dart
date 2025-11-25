import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Lugares turísticos de Quito';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(appTitle),
          centerTitle: true, // Centra el título del AppBar
        ),
        body: const SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 16), // Espacio antes de la primera sección
              TitleSection(
                name: 'Centro Histórico',
                location: 'Quito, Ecuador',
              ),
              ImageSection(
                image: 'images/centro-historico.jpg',
                ),
              SizedBox(height: 24), // Espacio entre fotos
              TitleSection(
                name: 'Mitad del mundo',
                location: 'Quito, Ecuador',
              ),
              ImageSection(
                image: 'images/mitad-del-mundo.JPG',
                ),
              SizedBox(height: 24),
              TitleSection(
                name: 'Teleférico',
                location: 'Quito, Ecuador',
              ),
              ImageSection(
                image: 'images/teleferico.jpg',
                ),
              SizedBox(height: 24),
              TitleSection(
                name: 'La Basílica',
                location: 'Quito, Ecuador',
              ),
              ImageSection(
                image: 'images/la-basilica.jpeg',
                ),
              SizedBox(height: 24),
              TitleSection(
                name: 'Panecillo',
                location: 'Quito, Ecuador',
              ),
              ImageSection(
                image: 'images/panecillo.jpg',
                ),
              SizedBox(height: 16), // Espacio al final
            ],
          ),
        ),
      ),
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Text(
            name,
            textAlign: TextAlign.center, // Centra el nombre
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text(
            location,
            textAlign: TextAlign.center, // Centra la ubicación
            style: TextStyle(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(color: color, icon: Icons.call, label: 'CALL'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'ROUTE'),
          ButtonWithText(color: color, icon: Icons.share, label: 'SHARE'),
        ],
      ),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, width: 600, height: 240, fit: BoxFit.cover);
  }
}
