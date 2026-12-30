import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_practice/note/note_controller.dart';

class AddNote extends StatelessWidget {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  AddNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Note")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Title",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(21),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: descController,
              decoration: InputDecoration(
                hintText: "Description",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(21),
                ),
              ),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.trim().isNotEmpty) {
                  Get.find<NoteController>().addNote({
                    'title': titleController.text,
                    'desc': descController.text,
                  });
                  Get.back();
                }
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
