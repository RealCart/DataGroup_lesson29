part of 'create_bloc.dart';

@immutable
final class CreateState {
  const CreateState({
    this.status = .initial,
  });

  final Statuses status;

  CreateState copyWith({required Statuses? status}) {
    return CreateState(
      status: status ?? this.status,
    );
  }
}
