import 'dart:io';
import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../model/diary_entry.dart';
import 'add_edit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<DiaryEntry> entries = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    refreshEntries();
  }

  // Fetch data from SQLite
  Future refreshEntries() async {
    setState(() => isLoading = true);
    entries = await DatabaseHelper.instance.readAllEntries();
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyDairy')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : entries.isEmpty
          ? const Center(child: Text('No entries yet. Write something!'))
          : ListView.builder(
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: entry.imagePath != null
                        ? Image.file(
                            File(entry.imagePath!),
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          )
                        : const Icon(Icons.book),
                    title: Text(
                      entry.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(entry.dateTime),
                    onTap: () async {
                      // Navigate to Edit page
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => AddEditScreen(entry: entry),
                        ),
                      );
                      refreshEntries(); // Refresh list on return
                    },
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await DatabaseHelper.instance.delete(entry.id!);
                        refreshEntries();
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const AddEditScreen()),
          );
          refreshEntries();
        },
      ),
    );
  }
}
