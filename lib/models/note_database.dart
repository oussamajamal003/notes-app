import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:notes_application/models/note.dart';
import 'package:notes_application/models/user.dart';
import 'package:path_provider/path_provider.dart';

class NoteDatabase extends ChangeNotifier {
  static late Isar isar;

  static Future<void> initialize() async {
    await Isar.initialize();

    if (kIsWeb) {
      isar = Isar.open(
        schemas: [NoteSchema, UserSchema],
        directory: Isar.sqliteInMemory,
        engine: IsarEngine.sqlite,
      );
    } else {
      final dir = await getApplicationDocumentsDirectory();
      isar = Isar.open(schemas: [NoteSchema, UserSchema], directory: dir.path);
    }
  }

  final List<Note> currentNotes = [];

  Future<void> addNote(String text) async {
    final newNote =
        Note()
          ..id = isar.notes.autoIncrement()
          ..text = text;
    isar.write((isar) {
      isar.notes.put(newNote);
    });
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    List<Note> fetchedNotes = isar.notes.where().findAll();
    currentNotes.clear();
    currentNotes.addAll(fetchedNotes);
    notifyListeners();
  }

  Future<void> updateNote(int id, String newText) async {
    final existingNode = isar.notes.get(id);
    if (existingNode != null) {
      existingNode.text = newText;
      isar.write((isar) {
        isar.notes.put(existingNode);
      });
      fetchNotes();
    }
  }

  Future<void> deleteNote(int id) async {
    isar.write((isar) {
      isar.notes.delete(id);
    });
    fetchNotes();
  }
}
