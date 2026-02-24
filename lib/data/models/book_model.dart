import 'package:book_reader_project/data/models/page_model.dart';

class BookModel {
  final String version;
  final String title;
  final List<PageModel> pages;

  const BookModel({
    required this.version,
    required this.title,
    required this.pages,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    final rawPages = json['pages'] as List<dynamic>? ?? [];

    return BookModel(
      version: json['version']?.toString() ?? '1.0',
      title: json['title'] as String? ?? 'Untitled',
      pages: rawPages
      .map((p) => PageModel.fromJson(p as Map<String, dynamic>))
      .toList(),
    );
  }


}
