import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:shopping_app/models/bag.dart';

class BagItem extends StatelessWidget {
  final Bag bag;
  const BagItem({super.key, required this.bag});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFF1F1F1),
      child: Stack(
        children: [
          Positioned(
            top: 25,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Image.asset(
                  'assets/images/${bag.imagePath}',
                  fit: BoxFit.contain,
                  width: 111,
                  height: 111,
                ),
                SizedBox(height: 11),
                Text(
                  bag.name,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Shop Now',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 4),
                Container(height: 2, width: 88, color: Colors.black),
              ],
            ),
          ),
          Positioned(
            right: 1,
            top: 1,
            child: Padding(
              padding: const EdgeInsets.only(top: 6, right: 9),
              child: Icon(FeatherIcons.heart, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
