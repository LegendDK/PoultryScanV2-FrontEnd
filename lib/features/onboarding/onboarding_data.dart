

import 'package:flutter/material.dart';

class OnboardingData {
  final IconData icon;
  final String title;
  final String description;

  const OnboardingData({
    required this.icon,
    required this.title,
    required this.description,
  });
}

const onboardingItems = [

  OnboardingData(
    icon: Icons.document_scanner_rounded,
    title: "Smart Poultry\nHealth Scanning",
    description:
    "Simply photograph your chicken's droppings and our AI instantly analyzes it for poultry diseases.",
  ),

  OnboardingData(
    icon: Icons.memory_rounded,
    title: "AI Disease\nDetection",
    description:
    "Powered by AI with high accuracy to detect Healthy, Salmonella and Coccidiosis.",
  ),

  OnboardingData(
    icon: Icons.analytics_rounded,
    title: "Track, Prevent\n& Protect",
    description:
    "Save every scan, monitor health trends and receive recommendations for your flock.",
  ),
];