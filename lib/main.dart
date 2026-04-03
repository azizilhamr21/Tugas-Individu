import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

void main() {
  runApp(MaterialApp(
    home: BookListScreen(),
  ));
}

class BookListScreen extends StatelessWidget {
  final List<Map<String, String>> books = [
  {
    'title': 'Algorithms to Live By',
    'author': 'Brian Christian',
    'description': 'Penjelasan tentang algoritma dalam kehidupan sehari-hari.',
    'pdf': 'assets/pdf/book1.pdf'
  },
  {
    'title': 'Python Crash Course',
    'author': 'Eric Matthes',
    'description': 'Belajar Python dari dasar sampai mahir.',
    'pdf': 'assets/pdf/book2.pdf'
  },
  {
    'title': 'Clean Code',
    'author': 'Robert C. Martin',
    'description': 'Panduan menulis kode yang bersih dan mudah dipahami.',
    'pdf': 'assets/pdf/book3.pdf'
  },
  {
    'title': 'Atomic Habits',
    'author': 'James Clear',
    'description': 'Cara membangun kebiasaan baik dan menghilangkan kebiasaan buruk.',
    'pdf': 'assets/pdf/book4.pdf'
  },
  {
    'title': 'The Pragmatic Programmer',
    'author': 'Andrew Hunt',
    'description': 'Tips dan prinsip penting dalam dunia pemrograman.',
    'pdf': 'assets/pdf/book5.pdf'
  },
  {
    'title': 'Deep Work',
    'author': 'Cal Newport',
    'description': 'Strategi untuk fokus dan produktif di era distraksi.',
    'pdf': 'assets/pdf/book6.pdf'
  },
  {
    'title': 'Rich Dad Poor Dad',
    'author': 'Robert Kiyosaki',
    'description': 'Pelajaran keuangan dari dua sudut pandang berbeda.',
    'pdf': 'assets/pdf/book7.pdf'
  },
  {
    'title': 'Think and Grow Rich',
    'author': 'Napoleon Hill',
    'description': 'Mindset dan prinsip untuk mencapai kesuksesan finansial.',
    'pdf': 'assets/pdf/book8.pdf'
  },
  {
    'title': 'Flutter for Beginners',
    'author': 'Alessandro Biessek',
    'description': 'Panduan lengkap belajar Flutter untuk pemula.',
    'pdf': 'assets/pdf/book9.pdf'
  },
  {
    'title': 'Data Science for Beginners',
    'author': 'Andrew Park',
    'description': 'Pengantar dasar dalam dunia data science.',
    'pdf': 'assets/pdf/book10.pdf'
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book List')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(books[index]['title']!),
            subtitle: Text(books[index]['author']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailScreen(
                    title: books[index]['title']!,
                    author: books[index]['author']!,
                    description: books[index]['description']!,
                    pdfPath: books[index]['pdf']!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String description;
  final String pdfPath;

  BookDetailScreen({
    required this.title,
    required this.author,
    required this.description,
    required this.pdfPath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: $title',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Author: $author',
                style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
            SizedBox(height: 12),
            Text('Description:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(description, style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Back'),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ReadingBookFile(pdfPath: pdfPath),
                  ),
                );
              },
              child: Text('Read the book'),
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatelessWidget {
  final String pdfPath;

  ReadingBookFile({required this.pdfPath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Read Book'),
      ),
      body: SfPdfViewer.asset(pdfPath),
    );
  }
}