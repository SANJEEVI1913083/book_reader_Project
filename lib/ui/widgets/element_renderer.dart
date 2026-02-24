import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/utils.dart';
import '../../data/models/element_model.dart';
import '../../data/models/style_model.dart';

class ElementRenderer extends StatelessWidget {
  final ElementModel element;

  const ElementRenderer({super.key, required this.element});

  @override
  Widget build(BuildContext context) {
    switch (element.type) {
      case 'column':
        return _buildColumn();
      case 'row':
        return _buildRow();
      case 'text':
        return _buildText();
      case 'image':
        return _buildImage();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildColumn() {
    final s = element.style;

    return _applyContainerStyle(
      style: s,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,  
                                        
        children: element.children
            .map((child) => ElementRenderer(element: child))
            .toList(),
      ),
    );
  }

  Widget _buildRow() {
  final s = element.style;

  return _applyContainerStyle(
    style: s,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.max, 
      children: element.children.map((child) {

        return Expanded(
          child: ElementRenderer(element: child),
        );
      }).toList(),
    ),
  );
}

  Widget _buildText() {
    final s = element.style;
    final value = element.data['value'] as String? ?? '';

    TextStyle textStyle = TextStyle(
      fontSize: s.fontSize ?? 14.0,
      color: parseHexColor(s.color),
    );

    if (s.fontFamily != null && s.fontFamily!.isNotEmpty) {
      try {
        textStyle = GoogleFonts.getFont(
          s.fontFamily!,
          textStyle: textStyle,
        );
      } catch (_) {}
    }

    return _applyContainerStyle(
      style: s,
      child: Text(
        value,
        style: textStyle,
        softWrap: true,      
        overflow: TextOverflow.clip, 
      ),
    );
  }

  Widget _buildImage() {
  final s = element.style;

  final url = element.data['src'] as String?
      ?? element.data['url'] as String?
      ?? element.data['value'] as String?
      ?? '';

  return _applyContainerStyle(
    style: s,
    child: url.isNotEmpty
        ? Image.network(
            url,
            width: s.width,
            height: s.height,
            fit: BoxFit.cover,      
            errorBuilder: (_, __, ___) => Container(
              height: s.height ?? 100,
              color: Colors.grey.shade200,
              child: const Icon(Icons.broken_image, color: Colors.grey),
            ),
            loadingBuilder: (_, child, progress) {
              if (progress == null) return child;
              return SizedBox(
                height: s.height ?? 100,
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              );
            },
          )
        : const SizedBox.shrink(),
  );
}

  Widget _applyContainerStyle({
    required StyleModel style,
    required Widget child,
  }) {
    final bg = parseHexColor(style.background);

    final hasPadding = (style.paddingTop ?? 0) > 0 ||
        (style.paddingBottom ?? 0) > 0 ||
        (style.paddingLeft ?? 0) > 0 ||
        (style.paddingRight ?? 0) > 0;

    return Container(
      width: style.width,
      height: style.height,
      color: bg == Colors.transparent ? null : bg,
      padding: hasPadding
          ? EdgeInsets.only(
              top:    style.paddingTop    ?? 0,
              bottom: style.paddingBottom ?? 0,
              left:   style.paddingLeft   ?? 0,
              right:  style.paddingRight  ?? 0,
            )
          : null,
      child: child,
    );
  }
}