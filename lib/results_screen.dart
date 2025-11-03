import 'package:adv_basic/data/questions.dart';
import 'package:adv_basic/summary/question_summary_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable
class ResultScreen extends StatelessWidget {
  ResultScreen(
      {super.key, required this.chosenAnswers, required this.restartScreen});
  final List<String> chosenAnswers;
  void Function() restartScreen;
  List<Map<String, Object>> get summaryData {
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < chosenAnswers.length; i++) {
      summary.add(
        {
          'question_index': i + 1,
          'question': questions[i].text,
          'correct_answer': questions[i].answers[0],
          'answer': chosenAnswers[i]
        },
      );
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final numTotalQuestion = summaryData.length;
    final numCorrectQuestion = summaryData.where((data) {
      return data['correct_answer'] == data['answer'];
    }).length;
    // TODO: implement build
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "You answer $numCorrectQuestion out of $numTotalQuestion question correctly ! ",
              style: GoogleFonts.lato(
                  color: Colors.amber, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 30,
            ),
            QuestionSummaryScreen(summaryData),
            TextButton.icon(
              icon: const Icon(
                Icons.restart_alt,
                color: Colors.deepOrange,
              ),
              onPressed: () {
                restartScreen();
              },
              label: Text(
                "Restart Quiz",
                style: GoogleFonts.lato(
                    color: Colors.deepOrange, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }
}
