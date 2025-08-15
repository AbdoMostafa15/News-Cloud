import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cvone/models/article_model.dart';
import 'package:cvone/service/news_service.dart';
import 'package:cvone/widgets/appbar.dart';
import 'package:cvone/widgets/verticalnewsbuilder.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class SportsNews extends StatelessWidget {
  const SportsNews({super.key});

  Future<List<ArticleModel>> _fetchSportsNews() async {
    return await NewsService(
      dio: Dio(),
      connectivity: Connectivity(),
    ).getNews(category: "business");
  }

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
          future: _fetchSportsNews(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('No bisuness news available'));
            }

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      SizedBox(height: 120, width: double.infinity),
                      const SizedBox(height: 20),
                      Verticalnewsbuilder(category: "business"),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
