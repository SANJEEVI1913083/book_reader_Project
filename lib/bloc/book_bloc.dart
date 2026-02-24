import 'package:book_reader_project/data/service/book_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:book_reader_project/bloc/book_event.dart';
import 'package:book_reader_project/bloc/book_state.dart';

class BookBloc extends Bloc<BookEvent, BookState> {
  final BookRepository _repository;

  BookBloc({required BookRepository repository}) 
  : _repository = repository,
  super(const BookInitial()) {
    on<FetchBookEvent>(_onFetchBook);
  }

  Future<void> _onFetchBook(
    FetchBookEvent event,
    Emitter<BookState> emit,
  ) async {
    emit(const BookLoading());

    try {
      final bookId = await _repository.fetchNewBookId();

      final book = await _repository.fetchBook(bookId);

      emit(BookLoaded(book));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }
}
