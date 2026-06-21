import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/note_model.dart';

final notesRepositoryProvider = Provider<NotesRepository>((ref) {
  return NotesRepository(FirebaseFirestore.instance, FirebaseAuth.instance);
});

class NotesRepository {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  NotesRepository(this._firestore, this._auth);

  String get _userId {
    final user = _auth.currentUser;
    if (user == null) throw Exception('User not authenticated');
    return user.uid;
  }

  Stream<List<NoteModel>> getNotesStream() {
    return _firestore
        .collection('notes')
        .where('userId', isEqualTo: _userId)
        .snapshots()
        .map((snapshot) {
          final notes = snapshot.docs
              .map((doc) => NoteModel.fromMap(doc.data(), doc.id))
              .toList();
          notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
          return notes;
        });
  }

  Future<void> addNote({
    required String title,
    required String description,
  }) async {
    final now = DateTime.now();
    final newNote = NoteModel(
      id: '',
      userId: _userId,
      title: title,
      description: description,
      createdAt: now,
      updatedAt: now,
    );

    await _firestore.collection('notes').add(newNote.toMap());
  }

  Future<void> updateNote({
    required String noteId,
    required String title,
    required String description,
  }) async {
    await _firestore.collection('notes').doc(noteId).update({
      'title': title,
      'description': description,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteNote(String noteId) async {
    await _firestore.collection('notes').doc(noteId).delete();
  }
}
