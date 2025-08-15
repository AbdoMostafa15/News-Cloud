import 'package:cvone/models/newsinfo.dart';
import 'package:cvone/screens/category_screen.dart'; // Make sure this exists
import 'package:cvone/widgets/horizontalnews.dart';
import 'package:flutter/material.dart';

class Horizontalnewsbuiler extends StatelessWidget {
  final Newsinfo category;
  const Horizontalnewsbuiler({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryScreen(category: category.text),
          ),
        );
      },
      child: Horizontalnews(info: category),
    );
  }
}
