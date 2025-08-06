import 'package:flutter/material.dart';
import 'package:inked/utils/app_colors.dart';
import 'package:inked/utils/navigator.dart';
import 'package:inked/widgets/bottom_bar.dart';

class CreateNoteScreen extends StatefulWidget {
    const CreateNoteScreen({super.key});

    @override
    State<CreateNoteScreen> createState() => _CreateNoteScreenState();
}

class _CreateNoteScreenState extends State<CreateNoteScreen> {

    final TextEditingController _controller = TextEditingController();

    List<String> lines = [];

    void _updateLines(String text) {
        setState(() {
            lines = text.split('\n');
        });
    }

    @override
    void dispose() {
        _controller.dispose();
        super.dispose();
    }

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
                backgroundColor: AppColors.darkBg,
                appBar: AppBar(
                    leading: IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () {
                            navigateMyNotes(context);
                        },
                    ),

                    actions: <Widget>[
                        IconButton(
                            icon: const Icon(Icons.save),
                            onPressed: () {
                                navigateMyNotes(context);
                                setState(() {
                                    lines = [];
                                    _controller.clear();
                                });
                            }
                        )
                    ],

                    backgroundColor: AppColors.darkBgLight,
                    foregroundColor: AppColors.textPrimary,
                ),
                body: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextField(
                        controller: _controller,
                        onChanged: _updateLines,
                        keyboardType: TextInputType.multiline,
                        maxLines: null,
                        // expands: true,
                        autocorrect: true,
                        decoration: InputDecoration(
                            hintText: "Start typing here...",
                            focusedBorder: OutlineInputBorder(),
                            filled: true,
                            fillColor: AppColors.textSecondary,
                        ),
                        style: TextStyle(
                            fontSize: 18,
                            color: AppColors. textPrimary
                        )
                    )
                ),

                bottomNavigationBar: BottomBar(),
            ),
        );
    }
}
