import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Заметки',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const NotesPage(),
    );
  }
}

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final TextEditingController controller = TextEditingController();
  final List<String> notes = [];

  // номер заметки, которую сейчас меняем. null — обычное добавление
  int? editIndex;

  void saveNote() {
    String text = controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Сначала введите текст')),
      );
      return;
    }

    setState(() {
      if (editIndex == null) {
        notes.add(text);
      } else {
        notes[editIndex!] = text;
        editIndex = null;
      }
      controller.clear();
    });
  }

  void startEdit(int index) {
    setState(() {
      editIndex = index;
      controller.text = notes[index];
    });
  }

  void cancelEdit() {
    setState(() {
      editIndex = null;
      controller.clear();
    });
  }

  void deleteNote(int index) {
    setState(() {
      notes.removeAt(index);

      if (editIndex == null) {
        return;
      }
      if (editIndex == index) {
        editIndex = null;
        controller.clear();
      } else if (index < editIndex!) {
        editIndex = editIndex! - 1;
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Заметки'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: controller,
              minLines: 1,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Текст заметки',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            if (editIndex != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('Редактируется заметка ${editIndex! + 1}'),
              ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: saveNote,
                  child: const Text('Сохранить'),
                ),
                if (editIndex != null) ...[
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: cancelEdit,
                    child: const Text('Отмена'),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Список заметок',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: notes.isEmpty
                  ? const Center(child: Text('Заметок пока нет'))
                  : ListView.builder(
                      itemCount: notes.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            leading: Text('${index + 1}'),
                            title: Text(notes[index]),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: 'Изменить',
                                  onPressed: () => startEdit(index),
                                  icon: const Icon(Icons.edit),
                                ),
                                IconButton(
                                  tooltip: 'Удалить',
                                  onPressed: () => deleteNote(index),
                                  icon: const Icon(Icons.delete),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
