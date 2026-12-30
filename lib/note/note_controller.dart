import 'package:get/get.dart';

class NoteController extends GetxController {
  final RxList<Map<String, dynamic>> _note = <Map<String, dynamic>>[].obs;

  // Get notes
  List<Map<String, dynamic>> getNote() => _note;

  // Events
  void addNote(Map<String, dynamic> note) {
    _note.add(note);
  }

  void deleteNote(int index) {
    _note.removeAt(index);
  }
}
