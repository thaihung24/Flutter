import 'package:flutter/material.dart';
import 'package:adv_basic/summary/summary_item_screen.dart';

class QuestionSummaryScreen extends StatelessWidget {
  const QuestionSummaryScreen(this.summaryData, {super.key});
  final List<Map<String, Object>> summaryData;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
            return SummaryItems(data);
          }).toList(),
        ),
      ),
    );
  }
}
