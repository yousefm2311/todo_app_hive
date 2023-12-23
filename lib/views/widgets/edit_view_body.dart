import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_hive/constants.dart';
import 'package:todo_app_hive/cubits/notes_cubit/notes_cubit.dart';
import 'package:todo_app_hive/models/note_model.dart';
import 'package:todo_app_hive/views/widgets/add_note_form.dart';
import 'package:todo_app_hive/views/widgets/custom_app_bar.dart';
import 'package:todo_app_hive/views/widgets/custom_text_field.dart';

class EditNoteViewBody extends StatefulWidget {
  const EditNoteViewBody({Key? key, required this.note}) : super(key: key);
  final NoteModel note;

  @override
  State<EditNoteViewBody> createState() => _EditNoteViewBodyState();
}

class _EditNoteViewBodyState extends State<EditNoteViewBody> {
  String? title, subTitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 50),
          CustomAppBar(
            onPressed: () {
              widget.note.title = title ?? widget.note.title;
              widget.note.subTitle = subTitle ?? widget.note.subTitle;
              widget.note.save();
              BlocProvider.of<NotesCubit>(context).getAllNotes();
              Navigator.of(context).pop();
            },
            title: 'Edit Note',
            icon: Icons.check,
          ),
          const SizedBox(height: 50),
          CustomTextField(
            hint: 'Title',
            controller:
                TextEditingController(text: widget.note.title.toString()),
            onChanged: (value) {
              title = value;
            },
          ),
          const SizedBox(height: 16),
          CustomTextField(
            onChanged: (value) {
              subTitle = value;
            },
            controller:
                TextEditingController(text: widget.note.subTitle.toString()),
            hint: 'Content',
            maxLines: 5,
          ),
          const SizedBox(height: 16),
          EditNoteColorsList(
            note: widget.note,
          )
        ],
      ),
    );
  }
}

class EditNoteColorsList extends StatefulWidget {
  const EditNoteColorsList({super.key, required this.note});

  final NoteModel note;
  @override
  State<EditNoteColorsList> createState() => _EditNoteColorsListState();
}

class _EditNoteColorsListState extends State<EditNoteColorsList> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = colors.indexOf(Color(widget.note.color));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: GestureDetector(
            onTap: () {
              currentIndex = index;
              widget.note.color = colors[currentIndex].value;
              setState(() {});
            },
            child: ColorItem(
              colorIsActive: currentIndex == index,
              color: colors[index],
            ),
          ),
        ),
        itemCount: colors.length,
      ),
    );
  }
}
