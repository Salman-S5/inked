import 'package:flutter/material.dart';
import 'package:inked/utils/app_colors.dart';
import 'package:inked/widgets/bottom_bar.dart';

class MyNotesScreen extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
        return Theme(
            data: Theme.of(context).copyWith(
                iconTheme: const IconThemeData(color: AppColors.textPrimary),
                dividerColor: AppColors.divider,
                textTheme: Theme.of(context).textTheme.apply(
                    bodyColor: AppColors.textPrimary,
                    displayColor: AppColors.textPrimary,
                ),
            ),
            child: Scaffold(
                body: Text("hello"),
                bottomNavigationBar: BottomBar(),
            ),
        );
    }
}
