import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cvone/models/article_model.dart';
import 'package:cvone/service/news_service.dart';
import 'package:cvone/widgets/appbar.dart';
import 'package:cvone/widgets/verticalnews.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class CategoryScreen extends StatelessWidget {
  final String category;
  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Customappbar(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: FutureBuilder<List<ArticleModel>>(
          future: NewsService(
            dio: Dio(),
            connectivity: Connectivity(),
          ).getNews(category: category),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: Text('Error loading $category news: ${snapshot.error}'),
              );
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text('No $category news available'));
            }

            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder:
                  (context, index) =>
                      Verticalnews(articleModel: snapshot.data![index]),
            );
          },
        ),
      ),
    );
  }
}
