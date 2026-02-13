import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_app/core/data/sources/local/app_database.dart';
import 'package:task_app/core/domain/usecase/event_bus.dart';
import 'package:task_app/feature/create/data/repository/create_repository_impl.dart';
import 'package:task_app/feature/create/data/source/local/create_local.dart';
import 'package:task_app/feature/create/presentation/bloc/create_bloc/create_bloc.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CreateBloc>(
      create: (_) => CreateBloc(
        eventBus: EventBus(),
        repository: CreateRepositoryImpl(
          local: CreateLocalImpl(
            database: AppDatabase(),
          ),
        ),
      ),
      child: Builder(
        builder: (context) {
          return BlocListener<CreateBloc, CreateState>(
            listener: (context, state) {
              if (state.status == .loading) {
                showDialog(
                  context: context,
                  builder: (context) {
                    return Center(
                      child: Container(
                        padding: const .all(20.0),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: .all(.circular(15.0)),
                        ),
                        child: CircularProgressIndicator.adaptive(),
                      ),
                    );
                  },
                );
              }

              if (state.status == .success) {
                log("POP???");
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              }
            },
            child: Scaffold(
              appBar: AppBar(
                centerTitle: true,
                title: Text("Создай задачу"),
              ),
              bottomNavigationBar: Padding(
                padding: const .only(bottom: kBottomNavigationBarHeight),
                child: TextButton(
                  onPressed: () {
                    BlocProvider.of<CreateBloc>(context).add(
                      CreateTaskEvent(
                        title: _titleController.text,
                        description: _descriptionController.text,
                      ),
                    );
                    log("Creating");
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                  ),
                  child: Text(
                    "Создать!",
                    style: TextStyle(
                      fontSize: 20.0,

                      fontWeight: .bold,
                    ),
                  ),
                ),
              ),
              body: SafeArea(
                child: Padding(
                  padding: const .symmetric(horizontal: 20.0),
                  child: Form(
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _titleController,
                          decoration: InputDecoration(
                            hintText: "Заголовок задачи",
                          ),
                        ),
                        TextFormField(
                          controller: _descriptionController,
                          decoration: InputDecoration(
                            hintText: "Описания задачи",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
