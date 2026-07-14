import 'package:flutter/material.dart';

class PageIndicator extends StatelessWidget {

  final int current;

  const PageIndicator({
    super.key,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      children: List.generate(

        3,

            (index) => AnimatedContainer(

          duration: const Duration(milliseconds: 300),

          margin: const EdgeInsets.only(right: 6),

          width: current == index ? 24 : 8,

          height: 8,

          decoration: BoxDecoration(

            color: current == index
                ? const Color(0xff2E7D5A)
                : const Color(0xffC8F5D8),

            borderRadius: BorderRadius.circular(30),

          ),

        ),

      ),

    );
  }
}