import 'package:flutter/material.dart';

void navigateHome(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
}

void navigateCreateNote(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil('/create_note', (route) => false);
}

void navigateMyNotes(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil('/my_notes', (route) => false);
}

// void navigateHome(BuildContext context) {
//     Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
// }

// void navigateHome(BuildContext context) {
//     Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
// }

// void navigateHome(BuildContext context) {
//     Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
// }
