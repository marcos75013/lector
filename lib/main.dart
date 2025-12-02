import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/tts/presentation/cubit/tts_cubit.dart';
import 'features/tts/presentation/screens/tts_screen.dart';


void main() {
  runApp(const TtsApp());
}

class TtsApp extends StatelessWidget {
  const TtsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lecteur Vocal',
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => TtsCubit(),
        child: const TtsScreen(),
      ),
    );
  }
}
