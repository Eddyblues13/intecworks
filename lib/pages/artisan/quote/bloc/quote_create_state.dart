import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum QuoteCreateStatus { initial, submitting, submitted, error }

class QuoteCreateState extends Equatable {
  final QuoteCreateStatus status;
  final List<QuoteItem> items;
  final String timeline;
  final String notes;
  final String? errorMessage;

  const QuoteCreateState({
    this.status = QuoteCreateStatus.initial,
    this.items = const [],
    this.timeline = '',
    this.notes = '',
    this.errorMessage,
  });

  double get laborTotal => items
      .where((i) => i.type == QuoteItemType.labor)
      .fold(0.0, (sum, i) => sum + i.totalPrice);

  double get materialTotal => items
      .where((i) => i.type == QuoteItemType.material)
      .fold(0.0, (sum, i) => sum + i.totalPrice);

  double get totalAmount => laborTotal + materialTotal;

  bool get isValid => items.isNotEmpty && timeline.isNotEmpty;

  QuoteCreateState copyWith({
    QuoteCreateStatus? status,
    List<QuoteItem>? items,
    String? timeline,
    String? notes,
    String? errorMessage,
  }) {
    return QuoteCreateState(
      status: status ?? this.status,
      items: items ?? this.items,
      timeline: timeline ?? this.timeline,
      notes: notes ?? this.notes,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, items, timeline, notes, errorMessage];
}
