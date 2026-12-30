import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_practice/count_controller.dart';
import 'package:getx_practice/note/add_note.dart';
import 'package:getx_practice/note/note_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  final countController = Get.put(CountController());
  final noteController = Get.put(NoteController());

  MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Notes"),
      ),
      body: Obx(() {
        List<Map<String, dynamic>> notes = noteController.getNote();
        return notes.isEmpty
            ? const Center(child: Text("No Notes Added Yet!!"))
            : ListView.builder(
                itemCount: notes.length,
                itemBuilder: (_, index) {
                  return ListTile(
                    title: Text(notes[index]['title'] ?? ''),
                    subtitle: Text(notes[index]['desc'] ?? ''),
                    trailing: IconButton(
                      onPressed: () {
                        noteController.deleteNote(index);
                      },
                      icon: const Icon(Icons.delete, color: Colors.red),
                    ),
                  );
                },
              );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => AddNote());
        },
        tooltip: 'Add Note',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Second Page")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Get.find<CountController>().decrement();
          },
          child: const Text("-"),
        ),
      ),
    );
  }
}
