import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'tts_state.dart';
import '../domain/tts_error_handler.dart';
import 'package:flutter/material.dart';


class TtsCubit extends Cubit<TtsState> {
  final FlutterTts flutterTts = FlutterTts();

  int _lastCharIndex = 0;
  bool _isPaused = false;

  TtsCubit() : super(const TtsState()) {
    _initTts();
  }

  Future<void> _initTts() async {
    final langs = await flutterTts.getLanguages;
    emit(state.copyWith(availableLanguages: langs.cast<String>()));
    await flutterTts.setLanguage(state.language);
  }

  void setText(String text) => emit(state.copyWith(text: text));

  void setVoice(VoiceType type) => emit(state.copyWith(voiceType: type));

  void setLanguage(String lang) async {
    await flutterTts.setLanguage(lang);
    emit(state.copyWith(language: lang));
  }

  void setSpeed(double speed) {
    flutterTts.setSpeechRate(speed);
    emit(state.copyWith(speed: speed));
  }

  Future<void> speak(BuildContext context) async {
    if (state.text.isEmpty) return;

    // ✅ Validation de longueur avant toute lecture
    if (!TtsErrorHandler.validateTextLength(context, state.text)) {
      return;
    }

    await flutterTts.stop();
    await flutterTts.setLanguage(state.language);
    await flutterTts.setSpeechRate(state.speed);
    await flutterTts.setPitch(1.0);

    // Sélection de la voix
    final voicesData = await flutterTts.getVoices;
    if (voicesData is List) {
      final voices = voicesData.cast<Map>().map((v) {
        return v.map((k, v) => MapEntry(k.toString(), v.toString()));
      }).toList();

      flutterTts.setProgressHandler((String text, int start, int end, String word) {
        emit(state.copyWith(currentWordEnd: end));
      });



      final filteredVoices = voices
          .where((v) => v['locale'] == state.language)
          .toList();

      if (filteredVoices.isNotEmpty) {
        Map<String, String> selectedVoice;

        if (state.voiceType == VoiceType.male) {
          selectedVoice = filteredVoices.firstWhere(
                (v) => v['name']!.toLowerCase().contains('frd') ||
                v['name']!.toLowerCase().contains('male'),
            orElse: () => filteredVoices.first,
          );
        } else {
          selectedVoice = filteredVoices.firstWhere(
                (v) => v['name']!.toLowerCase().contains('frc') ||
                v['name']!.toLowerCase().contains('female'),
            orElse: () => filteredVoices.first,
          );
        }

        await flutterTts.setVoice(selectedVoice);
      }
    }

    emit(state.copyWith(isPlaying: true));
    _isPaused = false;

    // Gestion de la position
    flutterTts.setProgressHandler((text, start, end, word) {
      _lastCharIndex = end;
    });

    flutterTts.setCompletionHandler(() {
      emit(state.copyWith(isPlaying: false));
      _lastCharIndex = 0;
      _isPaused = false;
    });

    await flutterTts.speak(state.text);
  }

  Future<void> stop() async {
    await flutterTts.stop();
    _lastCharIndex = 0;
    _isPaused = false;
    emit(state.copyWith(isPlaying: false));
  }

  /// ⚠️ Simule une pause (stop + mémorisation de la position)
  Future<void> pause() async {
    if (!_isPaused && state.isPlaying) {
      await flutterTts.stop();
      _isPaused = true;
      emit(state.copyWith(isPlaying: false));
    }
  }

  /// ⚠️ Simule une reprise à partir de la position mémorisée
  Future<void> resume() async {
    if (_isPaused) {
      final remainingText = state.text.substring(_lastCharIndex);
      _isPaused = false;
      emit(state.copyWith(isPlaying: true));
      await flutterTts.speak(remainingText);
    }
  }
}
