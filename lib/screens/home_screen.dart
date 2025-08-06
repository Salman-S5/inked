import 'package:flutter/material.dart';
import 'package:inked/screens/create_note.dart';
import 'package:inked/utils/app_colors.dart';
import 'package:inked/widgets/bottom_bar.dart';
import '../widgets/app_drawer.dart';

class HomeScreen extends StatefulWidget {
    const HomeScreen({super.key});

    @override
    State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

    void _navigateCreateNotePage() {
        Navigator.pop(context);
        Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreateNoteScreen()),
        );
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            backgroundColor: AppColors.darkBg,
            appBar: AppBar(
                backgroundColor: AppColors.darkBgLight,
                title: const Text(
                    'Home',
                    style: TextStyle(color: AppColors.textPrimary),
                ),
                iconTheme: const IconThemeData(
                    color: AppColors.textPrimary,
                ),
            ),
            drawer: const AppDrawer(),
            body: Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                        const Text(
                            'This is the home page!\nPress the button in the bottom right corner\nto create a new note!',
                            style: TextStyle(color: AppColors.textPrimary),
                        ),
                    ],
                ),
            ),
            floatingActionButton: SizedBox(
                width: 45,
                height: 45,
                child: FloatingActionButton(
                    onPressed: _navigateCreateNotePage,
                    tooltip: 'Make a new note',
                    backgroundColor: AppColors.darkBg,
                    foregroundColor: AppColors.textPrimary,
                    hoverColor: AppColors.accent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.add, size: 25),
                ),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
            bottomNavigationBar: BottomBar(),
        );
    }
}
