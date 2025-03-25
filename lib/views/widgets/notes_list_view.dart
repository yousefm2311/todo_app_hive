import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_hive/cubits/notes_cubit/notes_cubit.dart';
import 'package:todo_app_hive/models/note_model.dart';

import 'note_item.dart';

class NotesListView extends StatelessWidget {
  const NotesListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotesState>(
      builder: (context, state) {
        List<NoteModel> notes =
            BlocProvider.of<NotesCubit>(context).notes ?? [];
        return notes.isEmpty
            ? const Center(
                child:
                    Text('No data available', style: TextStyle(fontSize: 16)))
            : Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: notes.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: NoteItem(notes: notes[index]),
                      );
                    }),
              );
      },
    );
  }
}
