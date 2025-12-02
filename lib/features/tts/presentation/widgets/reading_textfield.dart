import 'package:flutter/material.dart';

class ReadingTextField extends StatefulWidget {
  final String initialText;
  final ValueChanged<String> onChanged;
  final bool isReading;
  final int? currentWordEnd; // 👈 ajout
  final ValueChanged<int>? onCursorChanged;

  const ReadingTextField({
    super.key,
    required this.initialText,
    required this.onChanged,
    required this.isReading,
    this.currentWordEnd,
    this.onCursorChanged, // 👈
  });


  @override
  State<ReadingTextField> createState() => _ReadingTextFieldState();
}

class _ReadingTextFieldState extends State<ReadingTextField>
    with SingleTickerProviderStateMixin {
  late final TextEditingController _controller;
  late final AnimationController _animController;
  late final Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _colorAnimation = ColorTween(
      begin: Colors.blueAccent,
      end: Colors.redAccent,
    ).animate(_animController);
  }

  @override
  void dispose() {
    _controller.dispose();
    _animController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ReadingTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialText != oldWidget.initialText) {
      _controller.text = widget.initialText;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isReading) {
      _animController.repeat(reverse: true);
    } else {
      _animController.stop();
    }

    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, _) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: widget.isReading
                  ? _colorAnimation.value ?? Colors.blueAccent
                  : Colors.grey.shade400,
              width: 2,
            ),
            boxShadow: widget.isReading
                ? [
              BoxShadow(
                color: (_colorAnimation.value ?? Colors.blueAccent)
                    .withOpacity(0.3),
                blurRadius: 8,
                spreadRadius: 2,
              )
            ]
                : [],
          ),
          child: widget.isReading
              ? _buildRichTextReading()
              : TextField(
            controller: _controller,
            onChanged: widget.onChanged,
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            style: const TextStyle(fontSize: 16, height: 1.5),
            decoration: InputDecoration(
              hintText: "Collez ici votre texte à lire...",
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.all(12),
              border: InputBorder.none,
            ),
          ),
        );
      },
    );
  }

  Widget _buildRichTextReading() {
    final text = _controller.text;
    if (text.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(12),
        child: Text(
          "Collez ici votre texte à lire...",
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    final end = (widget.currentWordEnd ?? 0).clamp(0, text.length);
    final before = text.substring(0, end);
    final after = text.substring(end);

    // trouver le mot en cours
    final lastSpace = before.lastIndexOf(' ');
    final startWord = lastSpace >= 0 ? lastSpace + 1 : 0;

    final beforeWord = text.substring(0, startWord);
    final currentWord = text.substring(startWord, end);
    final afterWord = text.substring(end);

    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: SingleChildScrollView(
        child: RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black,
              height: 1.5,
            ),
            children: [
              TextSpan(
                text: beforeWord,
                style: TextStyle(color: Colors.grey.shade700),
              ),
              TextSpan(
                text: currentWord,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: afterWord,
                style: const TextStyle(color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
