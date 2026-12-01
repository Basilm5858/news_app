import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/widgets/news_item.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Page", style: TextStyle(color: Colors.white)),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            SizedBox(height: 20),

            SearchBar(
              leading: Icon(Icons.search),
              hintText: "Search....",
              onChanged: (value) {
                if (value.isNotEmpty) {
                  context.read<ArticleProvider>().searchByCategory(value);
                }
              },
            ),
            SizedBox(height: 20),
            Consumer<ArticleProvider>(
              builder: (context, value, child) {
                final data = value.searchResult?.articles;
                if (data == null) {
                  return Card();
                } else if (data.isEmpty) {
                  return Text("Not Found");
                } else {
                  return Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        return NewsItem(article: data[index]);
                      },
                      itemCount: data.length,
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
