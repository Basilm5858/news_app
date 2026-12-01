import 'package:flutter/foundation.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/articles_service.dart';

class ArticleProvider extends ChangeNotifier {
  Articles? dataModel;
  Articles? searchResult;

  Future<void> getNews({required String category}) async {
    dataModel = await ArticlesService.fetchData(cat: category);
    notifyListeners();
  }

  Future<void> searchByCategory(String category) async {
    searchResult = await ArticlesService.search(category);
    notifyListeners();
  }

  void Clear_Article() {
    dataModel = null;
  }
}
