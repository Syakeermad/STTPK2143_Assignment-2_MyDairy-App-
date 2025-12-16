import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../database/db_helper.dart';
import '../model/diary_entry.dart';

class AddEditScreen extends StatefulWidget {
  final DiaryEntry? entry; // If null, we are adding. If exists, we are editing.

  const AddEditScreen({super.key, this.entry});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  String? _imagePath;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.entry?.title ?? '');
    _contentController = TextEditingController(
      text: widget.entry?.content ?? '',
    );
    _imagePath = widget.entry?.imagePath;
  }

  // Function to pick image
  Future _pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image == null) return;
    setState(() {
      _imagePath = image.path;
    });
  }

  Future _saveEntry() async {
    if (_formKey.currentState!.validate()) {
      final isUpdating = widget.entry != null;
      final currentTime = DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now());

      if (isUpdating) {
        final updatedEntry = DiaryEntry(
          id: widget.entry!.id,
          title: _titleController.text,
          content: _contentController.text,
          dateTime:
              currentTime, // Update time or keep original? Usually update.
          imagePath: _imagePath,
        );
        await DatabaseHelper.instance.update(updatedEntry);
      } else {
        final newEntry = DiaryEntry(
          title: _titleController.text,
          content: _contentController.text,
          dateTime: currentTime,
          imagePath: _imagePath,
        );
        await DatabaseHelper.instance.create(newEntry);
      }
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.entry != null ? 'Edit Diary' : 'Add Diary'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) =>
                    value!.isEmpty ? 'Title cannot be empty' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _contentController,
                decoration: const InputDecoration(labelText: 'Content'),
                maxLines: 5,
                validator: (value) =>
                    value!.isEmpty ? 'Content cannot be empty' : null,
              ),
              const SizedBox(height: 20),
              _imagePath != null
                  ? Image.file(File(_imagePath!), height: 200)
                  : const SizedBox(height: 10),
              ElevatedButton.icon(
                icon: const Icon(Icons.image),
                label: const Text('Pick Image'),
                onPressed: _pickImage,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveEntry,
                child: const Text('Save Entry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
