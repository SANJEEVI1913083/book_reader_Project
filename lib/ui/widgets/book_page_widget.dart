import 'package:book_reader_project/ui/widgets/element_renderer.dart';
import 'package:flutter/material.dart';
import '../../data/models/page_model.dart';

class BookPageWidget extends StatelessWidget {
  final PageModel page;
  final int pageIndex;
  final int totalPages;

  const BookPageWidget({
    super.key,
    required this.page,
    required this.pageIndex,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final availableWidth = screenWidth - 32;
    final scaleFactor = MediaQuery.of(context).size.height / page.height;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: availableWidth,
          height: page.height * scaleFactor,
          decoration: BoxDecoration(
            color: Colors.white30,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: page.elements
                      .map((el) => ElementRenderer(element: el))
                      .toList(),
                ),
              ),
        ),
      ),
    );
  }
}