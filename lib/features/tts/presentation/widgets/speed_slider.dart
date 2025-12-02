import 'package:flutter/material.dart';

class SpeedSlider extends StatefulWidget {
  final double speed;
  final ValueChanged<double> onChanged;

  const SpeedSlider({
    super.key,
    required this.speed,
    required this.onChanged,
  });

  @override
  State<SpeedSlider> createState() => _SpeedSliderState();
}

class _SpeedSliderState extends State<SpeedSlider>
    with SingleTickerProviderStateMixin {
  Color _sliderColor = Colors.blue;

  /// 7 étapes (de lent à rapide) avec 1.0x au centre
  final List<double> _steps = [
    0.5,
    0.7,
    0.85,
    1.0,
    1.15,
    1.3,
    1.5,
  ];

  @override
  void initState() {
    super.initState();

    // ✅ Valeur par défaut au centre (1.0x)
    if (!widget.speed.isFinite || widget.speed == 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onChanged(1.0);
      });
    }

    _updateColor();
  }

  @override
  void didUpdateWidget(covariant SpeedSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updateColor();
  }

  void _updateColor() {
    // de 0.5 (bleu froid) à 1.5 (rouge chaud)
    final ratio = ((widget.speed - 0.5) / (1.5 - 0.5)).clamp(0.0, 1.0);
    final color = Color.lerp(Colors.blue, Colors.redAccent, ratio)!;

    setState(() {
      _sliderColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    _updateColor();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 18),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 5,
            thumbColor: _sliderColor,
            activeTrackColor: _sliderColor,
            inactiveTrackColor: _sliderColor.withOpacity(0.3),
            overlayColor: _sliderColor.withOpacity(0.2),
            valueIndicatorColor: _sliderColor,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
            valueIndicatorTextStyle: const TextStyle(color: Colors.white),
          ),
          child: Slider(
            value: widget.speed,
            onChanged: (value) {
              // 🧲 Arrondi automatique vers la valeur la plus proche
              final closest = _steps.reduce((a, b) =>
              (value - a).abs() < (value - b).abs() ? a : b);

              widget.onChanged(closest);
              _updateColor();
            },
            min: 0.5,
            max: 1.5,
            divisions: _steps.length - 1, // ✅ 7 étapes
            label: "${widget.speed.toStringAsFixed(2)}x",
          ),
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.center,
          child: const Text(
            "Vitesse de lecture",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}
