import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cvone/models/article_model.dart';
import 'package:dio/dio.dart';

class NewsService {
  final Dio dio;
  final Connectivity connectivity;

  NewsService({required this.dio, required this.connectivity});

  Future<List<ArticleModel>> getNews({required String category}) async {
    // Check internet first
    final connectivityResult = await connectivity.checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      throw Exception('No internet connection');
    }

    try {
      final response = await dio.get(
        'https://gnews.io/api/v4/top-headlines?category=general&apikey=43b9a57dda0ad600af2c0050977903a7',
        queryParameters: {'country': 'eg', 'category': category},
      );
      return (response.data['articles'] as List)
          .map(
            (article) => ArticleModel(
              url: article['url'] ?? '',
              image: article['Image'] ?? '',
              title: article['title'] ?? '',
              subTitle: article['description'] ?? '',
            ),
          )
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch $category news: ${e.toString()}');
    }
  }
}
