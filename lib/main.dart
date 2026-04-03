import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const List<Map<String, String>> books = [
    {"title": "📘 Pentingnya Belajar", "desc": "Belajar meningkatkan wawasan.", "pdf": "assets/pdf/buku1.pdf"},
    {"title": "📘 Kunci Kesuksesan", "desc": "Kesuksesan butuh usaha.", "pdf": "assets/pdf/buku2.pdf"},
    {"title": "📘 Belajar dari Kegagalan", "desc": "Kegagalan adalah pembelajaran.", "pdf": "assets/pdf/buku3.pdf"},
    {"title": "📘 Disiplin", "desc": "Disiplin kunci sukses.", "pdf": "assets/pdf/buku4.pdf"},
    {"title": "📘 Manajemen Waktu", "desc": "Atur waktu dengan baik.", "pdf": "assets/pdf/buku5.pdf"},
    {"title": "📘 Ilmu", "desc": "Ilmu membuka masa depan.", "pdf": "assets/pdf/buku6.pdf"},
    {"title": "📘 Kerja Keras", "desc": "Kerja keras hasilkan sukses.", "pdf": "assets/pdf/buku7.pdf"},
    {"title": "📘 Percaya Diri", "desc": "Percaya diri penting.", "pdf": "assets/pdf/buku8.pdf"},
    {"title": "📘 Tantangan", "desc": "Tantangan adalah peluang.", "pdf": "assets/pdf/buku9.pdf"},
    {"title": "📘 Mimpi", "desc": "Mimpi adalah awal sukses.", "pdf": "assets/pdf/buku10.pdf"},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Perpustakaan Digital",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final books = MyApp.books;

    return Scaffold(
      appBar: AppBar(
        title: const Text("📚 Perpustakaan Digital"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: books.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              title: Text(
                books[index]["title"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(book: books[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Map<String, String> book;

  const DetailPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book["title"]!)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Deskripsi Buku",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(book["desc"]!),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text("Read the Book"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PdfPage(
                        title: book["title"]!,
                        assetPath: book["pdf"]!,
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

class PdfPage extends StatefulWidget {
  final String title;
  final String assetPath;

  const PdfPage({super.key, required this.title, required this.assetPath});

  @override
  State<PdfPage> createState() => _PdfPageState();
}

class _PdfPageState extends State<PdfPage> {
  String? localPath;

  @override
  void initState() {
    super.initState();
    loadPdf();
  }

  Future<void> loadPdf() async {
    try {
      final bytes = await rootBundle.load(widget.assetPath);

      final dir = await Directory.systemTemp.createTemp();
      final file = File("${dir.path}/${widget.assetPath.split('/').last}");

      await file.writeAsBytes(bytes.buffer.asUint8List());

      setState(() {
        localPath = file.path;
      });
    } catch (e) {
      print("ERROR PDF: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: localPath == null
          ? const Center(child: CircularProgressIndicator())
          : PDFView(filePath: localPath!),
    );
  }
}