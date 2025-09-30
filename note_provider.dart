import 'package:flutter/material.dart';
import 'db_helper.dart';

class NoteProvider extends ChangeNotifier {
  final DBHelper dbHelper = DBHelper();
  List<Map<String, dynamic>> _notes = [];
  List<Map<String, dynamic>> _filteredNotes = [];

  List<Map<String, dynamic>> get notes => _filteredNotes;

  Future<void> loadNotes() async {
    _notes = await dbHelper.getNotes();
    _filteredNotes = _notes;
    notifyListeners();
  }

  Future<void> addNote(String title, String content) async {
    await dbHelper.insert(title, content);
    await loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await dbHelper.delete(id);
    await loadNotes();
  }

  // ✅ NEW: Update Note
  Future<void> updateNote(int id, String title, String content) async {
    await dbHelper.update(id, title, content);
    await loadNotes();
  }

  void searchNotes(String query) {
    if (query.isEmpty) {
      _filteredNotes = _notes;
    } else {
      _filteredNotes = _notes
          .where((note) =>
              note["title"].toLowerCase().contains(query.toLowerCase()) ||
              note["content"].toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }
}
