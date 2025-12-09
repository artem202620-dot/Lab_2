import 'package:flutter/material.dart';
import '../models/book.dart';
import '../widgets/book_list_item.dart';
import '../widgets/book_form_modal.dart';

class BookListScreen extends StatefulWidget {
  const BookListScreen({Key? key}) : super(key: key);

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final List<Book> _initialBooks = [
    Book(
      title: 'Сто років самотності',
      author: 'Габріель Гарсіа Маркес',
      year: 1967,
    ),
    Book(title: '1984', author: 'Джордж Орвелл', year: 1949),
    Book(title: 'Зачарована Десна', author: 'Олександр Довженко', year: 1956),
    Book(title: 'Портрет Доріана Грея', author: 'Оскар Вайльд', year: 1890),
    Book(title: 'Майстер і Маргарита', author: 'Михайло Булгаков', year: 1967),
    Book(title: 'Кобзар', author: 'Тарас Шевченко', year: 1840),
    Book(title: 'Дюна', author: 'Френк Герберт', year: 1965),
  ];

  late List<Book> _books;

  @override
  void initState() {
    super.initState();
    _loadAndSortBooks();
  }

  void _sortBooks() {
    setState(() {
      _books.sort((a, b) => a.year.compareTo(b.year));
    });
  }

  void _loadAndSortBooks() {
    _books = List.from(_initialBooks);
    _sortBooks();
  }

  void _addBook(Book newBook) {
    _books.add(newBook);
    _sortBooks();
  }

  void _editBook(Book oldBook, Book updatedBook) {
    final index = _books.indexOf(oldBook);
    if (index != -1) {
      _books[index] = updatedBook;
      _sortBooks();
    }
  }

  void _showBookModal({Book? bookToEdit}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return BookFormModal(
          book: bookToEdit,
          onSave: (Book savedBook) {
            if (bookToEdit == null) {
              _addBook(savedBook);
            } else {
              _editBook(bookToEdit, savedBook);
            }
          },
        );
      },
    );
  }

  void _deleteBook(int index) {
    final deletedBook = _books[index];
    final deletedIndex = index;

    setState(() {
      _books.removeAt(index);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Книгу "${deletedBook.title}" видалено.'),
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: 'Скасувати',
          onPressed: () {
            setState(() {
              _books.insert(deletedIndex, deletedBook);
              _sortBooks();
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Бібліотека'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => _showBookModal(),
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: ListView.builder(
        itemCount: _books.length,
        itemBuilder: (context, index) {
          final book = _books[index];

          return Dismissible(
            key: ValueKey(book.title + book.year.toString() + index.toString()),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) {
              _deleteBook(index);
            },

            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Icon(Icons.delete, color: Colors.white, size: 36),
            ),

            child: Column(
              children: [
                BookListItem(
                  book: book,
                  onEdit: () => _showBookModal(bookToEdit: book),
                ),
                if (index < _books.length - 1)
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: Colors.grey,
                    indent: 20,
                    endIndent: 20,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
