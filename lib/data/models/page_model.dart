import 'package:book_reader_project/data/models/element_model.dart';

class PageModel {
  final double width;
  final double height;
  final String? background;
  final List<ElementModel> elements;

  const PageModel({
    required this.width,
    required this.height,
    this.background,
    required this.elements,
  });

  factory PageModel.fromJson(Map<String, dynamic> json) {
    final size = json['size'] as Map<String, dynamic>? ?? {};

    final layers = json['layers'] as List<dynamic>? ?? [];
    List<ElementModel> elements = [];

    if (layers.isNotEmpty) {
      final firstLayer = layers[0] as Map<String, dynamic>;
      final rawElements = firstLayer['elements'] as List<dynamic>? ?? [];
      elements = rawElements
          .map((e) => ElementModel.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    return PageModel(
      width: (size['width'] as num?)?.toDouble() ?? 794.0,
      height: (size['height'] as num?)?.toDouble() ?? 1123.0,
      background: json['background'] as String?,
      elements: elements,
    );
  }
}
