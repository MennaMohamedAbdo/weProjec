import 'package:flutter/material.dart';

class Answers extends StatelessWidget {
  final String question;
  final String answer;

  const Answers({super.key, required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDEEEB),
        elevation: 0,
        title: Text(
          question,
          style: const TextStyle(
            color: Color(0xFF6D4C41),
            fontWeight: FontWeight.bold,
            fontFamily: "arabicFont",
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF6D4C41)),
      ),
      backgroundColor: const Color(0xFFFDEEEB),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 600,
            ),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 8,
              shadowColor: Colors.brown.withOpacity(0.3),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFF9E4DC),
                      Color(0xFFFCE7E0),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.lightbulb_outline, color: Color(0xFF6D4C41)),
                        SizedBox(width: 8),
                        Text(
                          "الإجابة:",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6D4C41),
                            fontFamily: "arabicFont",
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      answer,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.6,
                        color: Color(0xFF3E2723),
                        fontFamily: "arabicFont",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
