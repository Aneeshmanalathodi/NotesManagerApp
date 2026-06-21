import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/notes_repository.dart';
import '../../domain/note_model.dart';

final notesStreamProvider = StreamProvider<List<NoteModel>>((ref) {
  final repository = ref.watch(notesRepositoryProvider);
  return repository.getNotesStream();
});

final notesControllerProvider = AsyncNotifierProvider<NotesController, void>(() {
  return NotesController();
});

class NotesController extends AsyncNotifier<void> {
  late final NotesRepository _repository;

  @override
  FutureOr<void> build() {
    _repository = ref.watch(notesRepositoryProvider);
  }

  Future<void> addNote(String title, String description) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repository.addNote(title: title, description: description));
  }

  Future<void> updateNote(String id, String title, String description) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repository.updateNote(noteId: id, title: title, description: description));
  }

  Future<void> deleteNote(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _repository.deleteNote(id));
  }
}
