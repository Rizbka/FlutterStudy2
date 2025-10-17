import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: GalleryScreen(), // home виджет - стартовая точка, экран - который будет показан пользователю сразу после запуска приложения
    );
  }
}

class GalleryScreen extends StatelessWidget { // GalleryScreen -
  final List<String> imagePaths = [
    'assets/Pictures/1pc.jpg',
    'assets/Pictures/2pc.jpg',
    'assets/Pictures/3pc.jpg',
    'assets/Pictures/4pc.jpg',
    'assets/Pictures/5pc.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Scaffold - стандартная структура страницы, каркас.
      appBar: AppBar(
        title: Text('Галерея'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0), // Отступы от краев экрана
        child: GridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: 8.0,
          mainAxisSpacing: 8.0,
          children: imagePaths.map((path) { // дети - пути к фоткам, которые обернуты в GestureDetector onTap !!!
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ImageDetailScreen(imagePath: path),
                  ),
                );
              },
              child: GridTile(
                child: Image.asset(path, fit: BoxFit.cover),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class ImageDetailScreen extends StatelessWidget { // класс,представляющий детальное окно изображения.
  final String imagePath; // обязательный аргумент imagePath - путь выбранного изображения

  ImageDetailScreen({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Изображение'),
      ),
      body: Center(
        child: Image.asset(imagePath),
      ),
    );
  }
}
// "Приложение использует StatelessWidget, что значит, что оно НЕ будет изменять своё состояние,
// но можно добавлять состояние через StatefulWidget, если вам нужно будет добавлять или изменять изображения динамически."...

