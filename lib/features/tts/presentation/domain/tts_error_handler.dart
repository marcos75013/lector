import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/tts_cubit.dart';
import '../cubit/tts_state.dart';

/// Classe centralisée pour la gestion des erreurs du lecteur vocal
class TtsErrorHandler {
  /// Vérifie si le texte dépasse la limite autorisée
  static bool validateTextLength(BuildContext context, String text) {
    const maxLength = 3000;
    if (text.length > maxLength) {
      _showErrorSnackBar(
        context,
        "Le texte est trop long (max $maxLength caractères).",
      );

      // On notifie le Cubit pour arrêter la lecture
      final cubit = context.read<TtsCubit>();
      cubit.emit(
        cubit.state.copyWith(
          isPlaying: false,
        ),
      );

      return false;
    }
    return true;
  }

  /// Affiche un SnackBar rouge avec le message d’erreur
  static void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
  }
}
