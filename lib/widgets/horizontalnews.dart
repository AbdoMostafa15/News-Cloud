import 'package:cvone/models/newsinfo.dart';
import 'package:flutter/material.dart';

class Horizontalnews extends StatelessWidget {
  const Horizontalnews({super.key, required this.info});
  final Newsinfo info;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 5),
      child: Container(
        height: 120,
        width: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(info.image),
            fit: BoxFit.fill,
          ),
        ),
        child: Center(
          child: Text(
            info.text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
