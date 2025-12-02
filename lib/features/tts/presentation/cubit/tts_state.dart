import 'package:equatable/equatable.dart';

enum VoiceType { male, female }

class TtsState extends Equatable {
  final String text;
  final VoiceType voiceType;
  final double speed;
  final bool isPlaying;
  final String language;
  final List<String> availableLanguages;
  final int currentWordEnd;


  const TtsState({
    this.text = '',
    this.voiceType = VoiceType.female,
    this.speed = 1.0,
    this.isPlaying = false,
    this.language = 'fr-FR',
    this.availableLanguages = const [],
    this.currentWordEnd = 0, // 👈 ajouté ici
  });


  TtsState copyWith({
    String? text,
    VoiceType? voiceType,
    double? speed,
    bool? isPlaying,
    String? language,
    List<String>? availableLanguages,
    int? currentWordEnd,
  }) {
    return TtsState(
      text: text ?? this.text,
      voiceType: voiceType ?? this.voiceType,
      speed: speed ?? this.speed,
      isPlaying: isPlaying ?? this.isPlaying,
      language: language ?? this.language,
      availableLanguages: availableLanguages ?? this.availableLanguages,
      currentWordEnd: currentWordEnd ?? this.currentWordEnd,
    );
  }


  @override
  List<Object?> get props => [
    text,
    voiceType,
    speed,
    isPlaying,
    language,
    availableLanguages,
    currentWordEnd,
  ];
}
