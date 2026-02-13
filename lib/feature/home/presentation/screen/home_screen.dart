import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_app/core/data/sources/local/app_database.dart';
import 'package:task_app/core/domain/usecase/event_bus.dart';
import 'package:task_app/feature/create/presentation/screen/create_screen.dart';
import 'package:task_app/feature/home/data/repository/home_repository_impl.dart';
import 'package:task_app/feature/home/data/sources/local/home_local.dart';
import 'package:task_app/feature/home/presentation/bloc/home_bloc/home_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeBloc>(
      create: (context) => HomeBloc(
        eventBus: EventBus(),
        repository: HomeRepositoryImpl(
          local: HomeLocalImpl(
            database: AppDatabase(),
          ),
        ),
      )..add(const GetTasksEvent()),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text("Список задачь"),
            ),
            floatingActionButton: IconButton(
              style: IconButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: .all(.circular(12.0)),
                ),
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CreateScreen(),
                  ),
                );
              },
              icon: Icon(
                Icons.plus_one,
                color: Colors.white,
              ),
            ),
            body: BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                if (state.status == .loading) {
                  return Center(
                    child: CircularProgressIndicator.adaptive(),
                  );
                }

                if (state.tasks.isEmpty) {
                  return Center(
                    child: Text("Пусто!"),
                  );
                }

                return RefreshIndicator.adaptive(
                  onRefresh: () async {
                    BlocProvider.of<HomeBloc>(context).add(GetTasksEvent());
                  },
                  child: ListView.separated(
                    padding: const .symmetric(horizontal: 20.0),
                    itemBuilder: (context, index) {
                      final item = state.tasks[index];

                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: .all(.circular(12.0)),
                          border: .all(color: Colors.black),
                        ),
                        child: Column(
                          mainAxisSize: .min,
                          children: [
                            Text("ID: ${item.id}"),
                            Text("Title: ${item.title}"),
                            Text("Description: ${item.description}"),
                            Text("DateTime: ${item.createdAt}"),
                            Text(
                              "CompletedAt: ${item.completedAt ?? "Is not completed yet"}",
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (_, _) => const SizedBox(
                      height: 10.0,
                    ),
                    itemCount: state.tasks.length,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
