import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingIcon extends StatelessWidget {
  final String image;

  const OnboardingIcon({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      height: 170,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.12),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: SvgPicture.asset(
          image,
          width: 82,
          height: 82,
        ),
      ),
    );
  }
}