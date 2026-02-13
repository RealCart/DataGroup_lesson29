part of 'home_bloc.dart';

@immutable
final class HomeState {
  const HomeState({
    this.tasks = const [],
    this.status = .initial,
  });

  final List<TaskEntity> tasks;
  final Statuses status;

  HomeState copyWith({
    List<TaskEntity>? tasks,
    Statuses? status,
  }) {
    return HomeState(
      tasks: tasks ?? this.tasks,
      status: status ?? this.status,
    );
  }
}
