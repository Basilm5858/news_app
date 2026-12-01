import 'package:flutter/material.dart';
import 'package:news_app/widgets/custom_category.dart';

class CategoriesPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Categories")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomCategory(
                    text: "Sports",
                    color: const Color(0xff123B63),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomCategory(
                    text: "Politics",
                    color: const Color(0xff3f6689),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: CustomCategory(
                    text: "Science",
                    color: const Color(0xff567d72),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomCategory(
                    text: "Business",
                    color: const Color(0xff8b704e),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
