import 'package:book_reader_project/data/models/style_model.dart';

class ElementModel {
  final String id;
  final String type;
  final StyleModel style;
  final Map<String, dynamic> data;
  final List<ElementModel> children;

  const ElementModel({
    required this.id,
    required this.type,
    required this.style,
    required this.data,
    required this.children,
  });

  factory ElementModel.fromJson(Map<String, dynamic> json) {
    final rawChildren = json['children'] as List<dynamic>? ?? [];
    return ElementModel(
      id:       json['id']   as String? ?? '',
      type:     json['type'] as String? ?? 'text',
      style:    StyleModel.fromJson(json['style'] as Map<String, dynamic>?),
      data:     json['data'] as Map<String, dynamic>? ?? {},
      children: rawChildren
          .map((c) => ElementModel.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
  }
}
