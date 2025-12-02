import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/tts_cubit.dart';
import '../cubit/tts_state.dart';
import '../widgets/speed_slider.dart';
import '../widgets/language_dropdown.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/voice_icon_selector.dart';
import '../widgets/reading_textfield.dart';



class TtsScreen extends StatelessWidget {
  const TtsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("LECT'OR"),
        backgroundColor: AppColors.background,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<TtsCubit, TtsState>(
          builder: (context, state) {
            final cubit = context.read<TtsCubit>();

            return Column(
              children: [
                /// Champ texte principal
                Expanded(
                  child: ReadingTextField(
                    initialText: state.text,
                    onChanged: cubit.setText,
                    isReading: state.isPlaying,
                    currentWordEnd: state.currentWordEnd, // 👈 ajouté
                  ),
                ),



                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: LanguageDropdown(
                        languages: state.availableLanguages,
                        selectedLanguage: state.language,
                        onChanged: cubit.setLanguage,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: VoiceIconSelector(
                        selected: state.voiceType,
                        onChanged: cubit.setVoice,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),


                /// Vitesse de lecture
                SpeedSlider(
                  speed: state.speed,
                  onChanged: cubit.setSpeed,
                ),

                const SizedBox(height: 25),

                /// Boutons de contrôle (icônes uniquement)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomButton(
                        icon: Icons.play_arrow_rounded,
                        color: AppColors.primary,
                        onPressed: () => cubit.speak(context),
                        tooltip: "Lire",
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomButton(
                        icon: Icons.pause_rounded,
                        color: Colors.orange,
                        onPressed: cubit.pause,
                        tooltip: "Pause",
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomButton(
                        icon: Icons.play_circle_fill_rounded,
                        color: Colors.green,
                        onPressed: cubit.resume,
                        tooltip: "Reprendre",
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomButton(
                        icon: Icons.stop_rounded,
                        color: AppColors.red,
                        onPressed: cubit.stop,
                        tooltip: "Stop",
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }
}
