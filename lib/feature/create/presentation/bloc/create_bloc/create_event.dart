part of 'create_bloc.dart';

@immutable
sealed class CreateEvent {
  const CreateEvent();
}

final class CreateTaskEvent extends CreateEvent {
  const CreateTaskEvent({
    required this.title,
    required this.description,
  });

  final String title;
  final String? description;
}
