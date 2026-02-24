

import 'package:equatable/equatable.dart';

abstract class BookEvent extends Equatable {
  const BookEvent();

  @override
  List<Object?> get props => [];
}

class FetchBookEvent extends BookEvent {
  final String? bookId;

  const FetchBookEvent({this.bookId});

  @override
  List<Object?> get props => [bookId];

}

