import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/client_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'post_job_event.dart';
import 'post_job_state.dart';

class PostJobBloc extends Bloc<PostJobEvent, PostJobState> {
  PostJobBloc() : super(const PostJobState()) {
    on<PostJobCategoriesLoaded>(_onCategoriesLoaded);
    on<PostJobCategorySelected>(_onCategorySelected);
    on<PostJobFieldUpdated>(_onFieldUpdated);
    on<PostJobImageAdded>(_onImageAdded);
    on<PostJobImageRemoved>(_onImageRemoved);
    on<PostJobSubmitted>(_onSubmitted);
  }

  Future<void> _onCategoriesLoaded(
    PostJobCategoriesLoaded event,
    Emitter<PostJobState> emit,
  ) async {
    emit(state.copyWith(status: PostJobStatus.loading));
    try {
      final json = await ClientAPI.getCategories();
      final categories = json
          .whereType<Map<String, dynamic>>()
          .map((e) => JobCategory.fromJson(e))
          .toList();
      emit(
        state.copyWith(status: PostJobStatus.initial, categories: categories),
      );
    } catch (e) {
      emit(
        state.copyWith(status: PostJobStatus.error, errorMessage: e.toString()),
      );
    }
  }

  void _onCategorySelected(
    PostJobCategorySelected event,
    Emitter<PostJobState> emit,
  ) {
    emit(state.copyWith(categoryId: event.categoryId, clearSubcategory: true));
  }

  void _onFieldUpdated(PostJobFieldUpdated event, Emitter<PostJobState> emit) {
    switch (event.field) {
      case 'subcategoryId':
        emit(state.copyWith(subcategoryId: event.value as String));
        break;
      case 'jobType':
        emit(state.copyWith(jobType: event.value as String));
        break;
      case 'description':
        emit(state.copyWith(description: event.value as String));
        break;
      case 'location':
        emit(state.copyWith(location: event.value as String));
        break;
    }
  }

  void _onImageAdded(PostJobImageAdded event, Emitter<PostJobState> emit) {
    emit(state.copyWith(imageUrls: [...state.imageUrls, event.imageUrl]));
  }

  void _onImageRemoved(PostJobImageRemoved event, Emitter<PostJobState> emit) {
    final updated = List<String>.from(state.imageUrls)..removeAt(event.index);
    emit(state.copyWith(imageUrls: updated));
  }

  Future<void> _onSubmitted(
    PostJobSubmitted event,
    Emitter<PostJobState> emit,
  ) async {
    emit(state.copyWith(status: PostJobStatus.submitting));
    try {
      final data = <String, dynamic>{
        'categoryId': state.categoryId,
        'description': state.description,
        'location': state.location,
        'jobType': state.jobType,
      };
      if (state.subcategoryId != null) {
        data['subcategoryId'] = state.subcategoryId;
      }
      if (state.imageUrls.isNotEmpty) {
        data['images'] = state.imageUrls;
      }
      await ClientAPI.createJob(data: data);
      emit(state.copyWith(status: PostJobStatus.submitted));
    } catch (e) {
      emit(
        state.copyWith(status: PostJobStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
