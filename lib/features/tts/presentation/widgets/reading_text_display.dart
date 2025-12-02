import 'package:flutter/material.dart';

class ReadingTextDisplay extends StatelessWidget {
  final String text;
  final int currentWordEnd;
  final bool isReading;

  const ReadingTextDisplay({
    super.key,
    required this.text,
    required this.currentWordEnd,
    required this.isReading,
  });

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) {
      return Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: const Text(
          "Collez ici votre texte à lire...",
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    final currentEnd = currentWordEnd.clamp(0, text.length);
    final readPart = text.substring(0, currentEnd);
    final remainingPart = text.substring(currentEnd);

    // Détection du mot courant
    final lastSpaceIndex = readPart.lastIndexOf(' ');
    final currentWordStart =
    lastSpaceIndex >= 0 ? lastSpaceIndex + 1 : 0;
    final currentWord = text.substring(currentWordStart, currentEnd);

    final beforeWord = text.substring(0, currentWordStart);
    final afterWord = text.substring(currentEnd);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isReading ? Colors.blueAccent : Colors.grey.shade400,
          width: 2,
        ),
      ),
      child: SingleChildScrollView(
        child: RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              height: 1.5,
            ),
            children: [
              TextSpan(
                text: beforeWord,
                style: TextStyle(
                  color: Colors.grey.shade600,
                ),
              ),
              if (isReading)
                TextSpan(
                  text: currentWord,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              TextSpan(
                text: afterWord,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
