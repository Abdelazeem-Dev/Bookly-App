part of 'feature_book_cubit.dart';

@immutable
sealed class FeatureBookState {}

final class FeatureBookInitial extends FeatureBookState {}
final class FeatureBookLoading extends FeatureBookState {}
final class FeatureBookLoaded extends FeatureBookState {
  final List<String> books;
  FeatureBookLoaded(this.books);
}
final class FeatureBookError extends FeatureBookState {
  final String errorMessage;
  FeatureBookError(this.errorMessage);
}

