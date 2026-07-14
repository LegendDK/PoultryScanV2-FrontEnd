import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/prediction_provider.dart';
import 'widgets/confidence_card.dart';
import 'widgets/explanation_card.dart';
import 'widgets/recommendation_card.dart';
import 'widgets/result_action_buttons.dart';
import 'widgets/result_header.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    final provider =
    context.watch<PredictionProvider>();

    if (provider.prediction == null) {
      return const Center(

        child: CircularProgressIndicator(),
      );
    }

    final result = provider.prediction!;

    return Scaffold(
      backgroundColor: const Color(0xffF4F8F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              ResultHeader(result: result),

              ExplanationCard(result: result),

              RecommendationCard(result: result),

              ConfidenceCard(result: result),

              const ResultActionButtons(),

            ],
          ),
        ),
      ),
    );
  }
}