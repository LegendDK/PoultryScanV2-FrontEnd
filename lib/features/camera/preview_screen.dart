import 'package:flutter/material.dart';

import 'widgets/preview_header.dart';
import 'widgets/preview_image.dart';
import 'widgets/preview_bottom_button.dart';

class PreviewScreen extends StatelessWidget {

  final String imagePath;

  const PreviewScreen({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [

            PreviewHeader(),

            Expanded(
              child: PreviewImage(
                imagePath: imagePath,
              ),
            ),

            PreviewBottomButton(
              imagePath: imagePath,
            ),

          ],
        ),
      ),
    );
  }
}