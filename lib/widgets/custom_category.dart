import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/screens/home_screen.dart';
import 'package:provider/provider.dart';

class CustomCategory extends StatelessWidget {
  final Color color;
  final String text;
  const CustomCategory({required this.color, required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        if (text.isNotEmpty) {
          context.read<ArticleProvider>().Clear_Article();
        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HomeScreen(category: text.toLowerCase()),
          ),
        );
      },
      child: Container(
        height: 70,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
