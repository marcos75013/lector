import 'package:flutter/material.dart';

import '../cubit/tts_state.dart';

class VoiceIconSelector extends StatelessWidget {
  final VoiceType selected;
  final ValueChanged<VoiceType> onChanged;

  const VoiceIconSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          tooltip: "Voix féminine",
          icon: Icon(
            Icons.female_rounded,
            size: 32,
            color: selected == VoiceType.female
                ? Colors.pinkAccent
                : Colors.grey[500],
          ),
          onPressed: () => onChanged(VoiceType.female),
        ),
        IconButton(
          tooltip: "Voix masculine",
          icon: Icon(
            Icons.male_rounded,
            size: 32,
            color: selected == VoiceType.male
                ? Colors.blueAccent
                : Colors.grey[500],
          ),
          onPressed: () => onChanged(VoiceType.male),
        ),
      ],
    );
  }
}
