import 'package:flutter/material.dart';
import 'package:todo_app_hive/models/note_model.dart';
import 'package:todo_app_hive/views/widgets/edit_view_body.dart';

class EditNoteView extends StatelessWidget {
  const EditNoteView({Key? key, required this.note}) : super(key: key);

  final NoteModel note;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: EditNoteViewBody(note: note),
    );
  }
}
