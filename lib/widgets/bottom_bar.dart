

import 'package:flutter/material.dart';
import 'package:inked/utils/navigator.dart';

class BottomBar extends StatelessWidget {
    const BottomBar({super.key});

    @override
    Widget build(BuildContext context) {
        return BottomAppBar(
            height: 60,
            color: Colors.grey[900],
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                    IconButton(
                        icon: Icon(Icons.home, color: Colors.white),
                        onPressed: () {
                            navigateHome(context);
                        },
                    ),
                    IconButton(
                        icon: Icon(Icons.note, color: Colors.white),
                        onPressed: () {
                            // Navigate to notes
                        },
                    ),
                ],
            ),
        );
    }
}
