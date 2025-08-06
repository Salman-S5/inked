import 'package:flutter/material.dart';
import 'package:inked/screens/home_screen.dart';
import '../utils/app_colors.dart';

class AppDrawer extends StatelessWidget {
    const AppDrawer({super.key});

    @override
    Widget build(BuildContext context) {
        return Drawer(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
            backgroundColor: AppColors.darkBg,

            child: Theme(
                data: Theme.of(context).copyWith(
                    iconTheme: const IconThemeData(color: AppColors.textPrimary),
                    listTileTheme: const ListTileThemeData(
                        textColor: AppColors.textPrimary,
                        iconColor: AppColors.textPrimary,
                    ),
                    dividerColor: AppColors.divider,
                ),
                child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                        DrawerHeader(
                            decoration: const BoxDecoration(color: AppColors.darkBg),
                            child: InkWell(
                                onTap: () {
                                    Navigator.pop(context);
                                    Navigator.pushReplacementNamed(context, '/');
                                },
                                child: const Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                        'Notes',
                                        style: TextStyle(
                                            color: AppColors.textPrimary,
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                        ),
                                    ),
                                ),
                            ),
                        ),
                        ListTile(
                            leading: const Icon(Icons.note),
                            title: const Text('Home'),
                            onTap: () {
                                Navigator.pop(context);
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => HomeScreen()),
                                );
                            },
                        ),
                        ListTile(
                            leading: const Icon(Icons.folder),
                            title: const Text('Folders'),
                            onTap: () {
                                Navigator.pop(context);
                                // TODO: Navigate to folders screen
                            },
                        ),
                        ListTile(
                            leading: const Icon(Icons.favorite),
                            title: const Text('Favorites'),
                            onTap: () {
                                Navigator.pop(context);
                                // TODO: Navigate to favorites screen
                            },
                        ),
                        const Divider(),
                        ListTile(
                            leading: const Icon(Icons.settings),
                            title: const Text('Settings'),
                            onTap: () {
                                Navigator.pop(context);
                                // TODO: Navigate to settings screen
                            },
                        ),
                        ListTile(
                            leading: const Icon(Icons.info),
                            title: const Text('About'),
                            onTap: () {
                                Navigator.pop(context);
                                // TODO: Show about dialog
                            },
                        ),
                    ],
                ),
            ),
        );
    }
}
