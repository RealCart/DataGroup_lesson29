part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {
  const HomeEvent();
}

final class GetTasksEvent extends HomeEvent {
  const GetTasksEvent();
}
