import 'package:flutter/material.dart';
import 'package:flutter_application/main.dart';

class AddNote extends StatefulWidget {
  const AddNote({super.key});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  @override

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 350),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Add Note',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              NoteWidget(
                titleController: _titleController,
                contentController: _contentController,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: SaveButton(
        onPressed: () {
          final title = _titleController.text;
          final content = _contentController.text;
          final note = Note(title: title, content: content);
          Navigator.pop(context, note);
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}




class NoteWidget extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController contentController;
  const NoteWidget({super.key, required this.titleController, required this.contentController});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: titleController,
          decoration: InputDecoration(
            labelText: 'Title',
            border: OutlineInputBorder(),
          ),
        ),
        TextFormField(
          controller: contentController,
          decoration: InputDecoration(
            labelText: 'Content',
            border: OutlineInputBorder(),
          ),
           maxLines: 5,
        ),
      ],
    );
  }
}



class SaveButton extends StatelessWidget {
  final VoidCallback onPressed;
  const SaveButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
      return ElevatedButton(
        onPressed: onPressed,
        child: Text('Save Note'),
      );
  }
}








