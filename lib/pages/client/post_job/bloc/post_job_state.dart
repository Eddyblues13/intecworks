import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum PostJobStatus { initial, loading, submitting, submitted, error }

class PostJobState extends Equatable {
  final PostJobStatus status;
  final List<JobCategory> categories;
  final String? categoryId;
  final String? subcategoryId;
  final String jobType; // fixedPrice or custom
  final String description;
  final String location;
  final List<String> imageUrls;
  final String? errorMessage;

  const PostJobState({
    this.status = PostJobStatus.initial,
    this.categories = const [],
    this.categoryId,
    this.subcategoryId,
    this.jobType = 'custom',
    this.description = '',
    this.location = '',
    this.imageUrls = const [],
    this.errorMessage,
  });

  /// Subcategories for the selected category.
  List<JobSubcategory> get subcategories {
    if (categoryId == null) return [];
    final cat = categories.where((c) => c.id == categoryId).firstOrNull;
    return cat?.subcategories ?? [];
  }

  bool get canSubmit =>
      categoryId != null && description.length >= 10 && location.isNotEmpty;

  PostJobState copyWith({
    PostJobStatus? status,
    List<JobCategory>? categories,
    String? categoryId,
    String? subcategoryId,
    String? jobType,
    String? description,
    String? location,
    List<String>? imageUrls,
    String? errorMessage,
    bool clearSubcategory = false,
  }) {
    return PostJobState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      categoryId: categoryId ?? this.categoryId,
      subcategoryId: clearSubcategory
          ? null
          : (subcategoryId ?? this.subcategoryId),
      jobType: jobType ?? this.jobType,
      description: description ?? this.description,
      location: location ?? this.location,
      imageUrls: imageUrls ?? this.imageUrls,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    categories,
    categoryId,
    subcategoryId,
    jobType,
    description,
    location,
    imageUrls,
    errorMessage,
  ];
}
