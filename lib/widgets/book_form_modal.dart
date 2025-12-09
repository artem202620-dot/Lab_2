import 'package:flutter/material.dart';
import '../models/book.dart';

class BookFormModal extends StatefulWidget {
  final Book? book;
  final Function(Book) onSave;

  const BookFormModal({Key? key, this.book, required this.onSave})
    : super(key: key);

  @override
  _BookFormModalState createState() => _BookFormModalState();
}

class _BookFormModalState extends State<BookFormModal> {
  final _formKey = GlobalKey<FormState>();
  late String _title;
  late String _author;
  late String _year;

  @override
  void initState() {
    super.initState();
    _title = widget.book?.title ?? '';
    _author = widget.book?.author ?? '';
    _year = widget.book?.year.toString() ?? '';
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final newBook = Book(
        title: _title,
        author: _author,
        year: int.parse(_year),
      );
      widget.onSave(newBook);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.book != null;
    return Padding(
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                isEditing ? 'Редагувати Книгу' : 'Додати Нову Книгу',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              TextFormField(
                initialValue: _title,
                decoration: const InputDecoration(labelText: 'Назва'),
                validator: (value) => (value == null || value.isEmpty)
                    ? 'Будь ласка, введіть назву'
                    : null,
                onSaved: (value) => _title = value!,
              ),
              TextFormField(
                initialValue: _author,
                decoration: const InputDecoration(labelText: 'Автор'),
                validator: (value) => (value == null || value.isEmpty)
                    ? 'Будь ласка, введіть автора'
                    : null,
                onSaved: (value) => _author = value!,
              ),
              TextFormField(
                initialValue: _year,
                decoration: const InputDecoration(labelText: 'Рік Видання'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || int.tryParse(value) == null) {
                    return 'Рік має бути числом';
                  }
                  return null;
                },
                onSaved: (value) => _year = value!,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submit,
                child: Text(isEditing ? 'Зберегти Зміни' : 'Додати Книгу'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
