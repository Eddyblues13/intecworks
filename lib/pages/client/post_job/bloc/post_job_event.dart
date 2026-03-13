import 'package:equatable/equatable.dart';

abstract class PostJobEvent extends Equatable {
  const PostJobEvent();
  @override
  List<Object?> get props => [];
}

class PostJobCategoriesLoaded extends PostJobEvent {
  const PostJobCategoriesLoaded();
}

class PostJobCategorySelected extends PostJobEvent {
  final String categoryId;
  const PostJobCategorySelected(this.categoryId);
  @override
  List<Object?> get props => [categoryId];
}

class PostJobFieldUpdated extends PostJobEvent {
  final String field;
  final dynamic value;
  const PostJobFieldUpdated({required this.field, required this.value});
  @override
  List<Object?> get props => [field, value];
}

class PostJobImageAdded extends PostJobEvent {
  final String imageUrl;
  const PostJobImageAdded(this.imageUrl);
  @override
  List<Object?> get props => [imageUrl];
}

class PostJobImageRemoved extends PostJobEvent {
  final int index;
  const PostJobImageRemoved(this.index);
  @override
  List<Object?> get props => [index];
}

class PostJobSubmitted extends PostJobEvent {
  const PostJobSubmitted();
}
