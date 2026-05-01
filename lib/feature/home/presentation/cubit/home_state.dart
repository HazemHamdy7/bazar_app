import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Category> categories;
  final List<Product> products;

  HomeLoaded({required this.categories, required this.products});
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);
}
