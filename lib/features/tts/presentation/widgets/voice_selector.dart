import 'package:flutter/material.dart';
import '../cubit/tts_state.dart';

class VoiceSelector extends StatelessWidget {
  final VoiceType selected;
  final ValueChanged<VoiceType> onChanged;

  const VoiceSelector({super.key, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ChoiceChip(
          label: const Text("Féminine"),
          selected: selected == VoiceType.female,
          onSelected: (_) => onChanged(VoiceType.female),
        ),
        const SizedBox(width: 10),
        ChoiceChip(
          label: const Text("Masculine"),
          selected: selected == VoiceType.male,
          onSelected: (_) => onChanged(VoiceType.male),
        ),
      ],
    );
  }
}
