import 'package:book_reader_project/data/service/book_repository.dart';
import 'package:book_reader_project/ui/screens/book_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _lineController;
  late Animation<double> _lineAnimation;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    _lineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _lineAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _lineController, curve: Curves.easeOut));

    _lineController.forward();

    _initAndNavigate();
  }

  Future<void> _initAndNavigate() async {
    final repository = BookRepository();
    String? bookId;

    final results = await Future.wait([
      Future.delayed(const Duration(milliseconds: 1500)),
      _fetchBookId(repository),
    ]);

    bookId = results[1] as String?;

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => BookScreen(preloadedBookId: bookId),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeIn),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  Future<String?> _fetchBookId(BookRepository repository) async {
    try {
      return await repository.fetchNewBookId();
    } catch (_) {
      return null;
    }
  }

  @override
  void dispose() {
    _lineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1F26),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.menu_book, size: 56, color: Colors.white),

            const SizedBox(height: 16),

            const Text(
              'Book Reader',
              style: TextStyle(
                color: Color(0xFFFAFAF8),
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.15 * 16,
              ),
            ),

            const SizedBox(height: 12),

            AnimatedBuilder(
              animation: _lineAnimation,
              builder: (_, __) {
                return Container(
                  width: 24 * _lineAnimation.value,
                  height: 2,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2B5BE0),
                    borderRadius: BorderRadius.circular(1),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
