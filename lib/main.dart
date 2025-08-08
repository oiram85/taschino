import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const TaschinoApp());
}

class TaschinoApp extends StatelessWidget {
  const TaschinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taschino',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const TaschinoHomePage(),
    );
  }
}

class TaschinoHomePage extends StatefulWidget {
  const TaschinoHomePage({super.key});

  @override
  State<TaschinoHomePage> createState() => _TaschinoHomePageState();
}

class _TaschinoHomePageState extends State<TaschinoHomePage> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _notes = [];
  String _searchQuery = '';

  void _addNote(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _notes.insert(0, {
        'text': text.trim(),
        'timestamp': DateTime.now(),
        'tag': 'Idea',
      });
      _controller.clear();
    });
  }

  void _removeNoteAt(int index) {
    setState(() {
      _notes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredNotes = _notes
        .where((note) =>
            note['text'].toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Taschino', style: GoogleFonts.poppins(fontSize: 24)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _addNote(_controller.text),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _controller,
              onChanged: (value) => setState(() {
                _searchQuery = value;
              }),
              onSubmitted: _addNote,
              decoration: InputDecoration(
                hintText: 'Crea o cerca una nota...',
                filled: true,
                fillColor: Colors.orange.shade50,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _notes.length,
        itemBuilder: (context, index) {
          final note = _notes[index];
          final matches = note['text']
              .toLowerCase()
              .contains(_searchQuery.toLowerCase());
          return Dismissible(
            key: Key(note.toString()),
            direction: DismissDirection.endToStart,
            onDismissed: (_) => _removeNoteAt(index),
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              color: Colors.red,
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: Opacity(
              opacity: matches || _searchQuery.isEmpty ? 1.0 : 0.3,
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  title: Text(note['text']),
                  subtitle: Text(
                    '${note['timestamp']}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  trailing: Chip(
                    label: Text(note['tag']),
                    backgroundColor: Colors.orange.shade200,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}