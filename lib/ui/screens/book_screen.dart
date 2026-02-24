import 'package:book_reader_project/bloc/book_bloc.dart';
import 'package:book_reader_project/bloc/book_event.dart';
import 'package:book_reader_project/bloc/book_state.dart';
import 'package:book_reader_project/core/theme.dart';
import 'package:book_reader_project/data/service/book_repository.dart';
import 'package:book_reader_project/ui/screens/error_screen.dart';
import 'package:book_reader_project/ui/screens/loading_screen.dart';
import 'package:book_reader_project/ui/widgets/Book_page_widget.dart';
import 'package:book_reader_project/ui/widgets/appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookScreen extends StatefulWidget {
  
  final String? preloadedBookId;

  const BookScreen({super.key, this.preloadedBookId});


  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose(); 
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
  }

  void _goToPreviousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goToNextPage(int totalPages) {
    if (_currentPage < totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) =>BookBloc(repository: BookRepository())
    ..add(FetchBookEvent(bookId: widget.preloadedBookId)),
    child: BlocBuilder<BookBloc, BookState>(
        builder: (context, state) {
          final isLoading = state is BookLoading;

          return Scaffold(
            backgroundColor: AppTheme.background,
            appBar: BookAppBar(
              isLoading: isLoading,
              onRefresh: () {
                _currentPage = 0;
                if (_pageController.hasClients) {
                  _pageController.jumpToPage(0);
                }
                // Refresh always calls /new for a fresh book (no preloaded ID)
                context.read<BookBloc>().add(const FetchBookEvent());
              },
            ),
            body: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: _buildBody(context, state),
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildBody(BuildContext context, BookState state) {

    if (state is BookLoading || state is BookInitial) {
      return const LoadingScreen(key: ValueKey('loading'));
    }

    if (state is BookError) {
      return ErrorScreen(
        key: const ValueKey('error'),
        message: state.message,
        onRetry: () => context.read<BookBloc>().add(const FetchBookEvent()),
      );
    }
    
    if (state is BookLoaded) {
      final book = state.book;
      final pages = book.pages;

      if (pages.isEmpty) {
        return const Center(
          key: ValueKey('empty'),
          child: Text('This book has no pages.', style: TextStyle(color: AppTheme.muted)),
        );
      }

      return Column(
        key: const ValueKey('loaded'),
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: pages.length,
              itemBuilder: (context, index) {
                return SingleChildScrollView(
                  child: BookPageWidget(
                    page: pages[index],
                    pageIndex: index,
                    totalPages: pages.length,
                  ),
                );
              },
            ),
          ),

          if (pages.length > 1)
            _buildPageIndicator(pages.length),
        ],
      );
    }

        return const SizedBox.shrink();
  }

  Widget _buildPageIndicator(int totalPages) {
    return Container(
      height: 48,
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Previous arrow
          IconButton(
            onPressed: _goToPreviousPage,
            icon: Icon(
              Icons.arrow_back_ios,
              size: 20,
              color: _currentPage > 0
                  ? const Color(0xFF1B1F26)
                  : Colors.grey.shade300,
            ),
          ),

          // Dot indicators
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(totalPages, (index) {
              final isActive = index == _currentPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width:  isActive ? 8 : 6,
                height: isActive ? 8 : 6,
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFF2B5BE0)
                      : const Color(0xFFD0D0D0),
                  borderRadius: BorderRadius.circular(isActive ? 4 : 3),
                ),
              );
            }),
          ),

          // Next arrow
          IconButton(
            onPressed: () => _goToNextPage(totalPages),
            icon: Icon(
              Icons.arrow_forward_ios,
              size: 20,
              color: _currentPage < totalPages - 1
                  ? const Color(0xFF1B1F26)
                  : Colors.grey.shade300,
            ),
          ),
        ],
      ),
    );
  }

}
