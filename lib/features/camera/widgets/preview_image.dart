import 'dart:io';
import 'package:flutter/material.dart';

class PreviewImage extends StatelessWidget {

  final String imagePath;

  const PreviewImage({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Image.file(
          File(imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}