import 'dart:convert';

import 'package:book_reader_project/data/models/book_model.dart';
import 'package:http/http.dart' as http;

class BookRepository {
  static const String _baseUrl = 'https://apidev.cloud/task';

  Future<String> fetchNewBookId() async {
    final uri = Uri.parse('$_baseUrl/new');
    final response = await http.get(uri).timeout(
      const Duration(seconds: 15),
      onTimeout: () => throw Exception('Request timed out. Check your connection.'),
    );

    if ( response.statusCode == 200 ) {
      
      final json = jsonDecode(response.body) as Map<String, dynamic>;

      final message = json['message'] as String?;
      final id = json['id']?.toString();

      if (message == 'Page generated successfully' && id != null && id.isNotEmpty) {
        return id;
      } else {
        throw Exception('Unexpected response: $message');
      }
    } else {
      throw Exception('Failed to get book ID. Status: ${response.statusCode}');
    }
  }

  Future<BookModel> fetchBook(String id) async {
    final uri = Uri.parse('$_baseUrl/getbook/$id');
    final response = await http.get(uri).timeout(
      const Duration(seconds: 15),
      onTimeout: () => throw Exception('Request timed out. Check your connection.'),
    );

    if (response.statusCode == 200) {
      print('Received response from /getbook/$id: ${response.body}'); 
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return BookModel.fromJson(json);
    } else {
      throw Exception('Failed to load book. Status: ${response.statusCode}');
    }
  }
}