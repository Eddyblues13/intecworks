// ── Client Home BLoC Events ──
import 'package:equatable/equatable.dart';

abstract class ClientHomeEvent extends Equatable {
  const ClientHomeEvent();

  @override
  List<Object?> get props => [];
}

class ClientHomeLoaded extends ClientHomeEvent {
  const ClientHomeLoaded();
}

class ClientHomeCategorySelected extends ClientHomeEvent {
  final String categoryId;
  const ClientHomeCategorySelected(this.categoryId);

  @override
  List<Object?> get props => [categoryId];
}

class ClientHomeRefreshed extends ClientHomeEvent {
  const ClientHomeRefreshed();
}

class ClientHomeSearchTapped extends ClientHomeEvent {
  const ClientHomeSearchTapped();
}
