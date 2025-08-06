import 'package:flutter/material.dart';
import 'package:inked/screens/create_note.dart';
import 'package:inked/screens/my_notes.dart';
import 'package:inked/utils/app_colors.dart';
import 'screens/home_screen.dart';

void main() {
    runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
    const NotesApp({super.key});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            title: 'Notes App',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: AppColors.darkBg),
            ),
            initialRoute: '/',
            routes: {
                '/': (context) => const HomeScreen(),
                '/create_note': (context) => CreateNoteScreen(),
                '/my_notes': (context) => MyNotesScreen(),
            },
        );
    }
}
