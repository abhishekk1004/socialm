import 'package:flutter/material.dart';

// ignore: non_constant_identifier_names
Widget loginCard(String image, String label) {
  return SizedBox(
    height: 70,
    child: Card(
      color: Colors.purple.shade50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Note: assets might be missing
          // Image.asset(
          //   image,
          //   height: 30,
          //   width: 30,
          // ),
          const Icon(Icons.account_circle, size: 30),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Text(label),
          ),
        ],
      ),
    ),
  );
}
