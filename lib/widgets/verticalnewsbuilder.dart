import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cvone/models/article_model.dart';
import 'package:cvone/service/news_service.dart';
import 'package:cvone/widgets/verticalnews.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class Verticalnewsbuilder extends StatefulWidget {
  const Verticalnewsbuilder({super.key, required this.category});
  final String category;

  @override
  State<Verticalnewsbuilder> createState() => _VerticalnewsbuilderState();
}

class _VerticalnewsbuilderState extends State<Verticalnewsbuilder> {
  late Future<List<ArticleModel>> _newsFuture;

  @override
  void initState() {
    super.initState();
    _newsFuture = _fetchNews();
  }

  Future<List<ArticleModel>> _fetchNews() async {
    try {
      return await NewsService(
        dio: Dio(),
        connectivity: Connectivity(),
      ).getNews(category: widget.category);
    } catch (e) {
      throw Exception('Failed to load ${widget.category} news: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: _newsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('No ${widget.category} news available'));
        }

        return ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            return Verticalnews(articleModel: snapshot.data![index]);
          },
        );
      },
    );
  }
}
