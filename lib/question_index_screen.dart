import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionIndex extends StatelessWidget {
  const QuestionIndex(this.items, {super.key});

  final Map<String, Object> items;
  @override
  Widget build(BuildContext context) {
    Color? correction;

    if (items['answer'] == items['correct_answer']) {
      correction = const Color.fromARGB(255, 8, 175, 61);
    } else {
      correction = const Color.fromARGB(255, 138, 81, 236);
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 7, horizontal: 20),
      height: 40,
      width: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: correction,
      ),
      child: Text(
        "heloo",
        style: GoogleFonts.lato(
            color: const Color.fromARGB(255, 22, 2, 56),
            fontWeight: FontWeight.bold),
      ),
    );
  }
}
