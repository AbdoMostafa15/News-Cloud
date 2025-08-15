import 'package:cvone/models/newsinfo.dart';
import 'package:cvone/screens/category_screen.dart';
import 'package:cvone/widgets/appbar.dart';
import 'package:cvone/widgets/horizontalnewsbuilder.dart';
import 'package:cvone/widgets/verticalnewsbuilder.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

List<Newsinfo> info = const [
  Newsinfo(text: "sports", image: "assets/sports.jpeg"),
  Newsinfo(text: "technology", image: "assets/technology.png"),
  Newsinfo(text: "business", image: "assets/business.jpg"),
  Newsinfo(text: "health", image: "assets/health.jpg"),
  Newsinfo(text: "science", image: "assets/science.jpg"),
];

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Customappbar(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: info.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 2),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => CategoryScreen(
                                        category: info[index].text,
                                      ),
                                ),
                              );
                            },
                            child: Horizontalnewsbuiler(category: info[index]),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Verticalnewsbuilder(category: "general"),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
