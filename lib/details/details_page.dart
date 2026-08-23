import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_lesson_2/database/app_repository.dart';
import 'package:todo_lesson_2/database/todo.dart';
import 'package:todo_lesson_2/details/details_cubit.dart';
import 'package:todo_lesson_2/details/details_state.dart';

class DetailsPage extends StatefulWidget {
  final int index;
  final Todo todo;
  final AppRepository repository;

  const DetailsPage({
    super.key,
    required this.index,
    required this.todo,
    required this.repository,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late final TextEditingController _titleController;
  late final DetailsCubit _cubit;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.todo.title);
    _cubit = DetailsCubit(widget.repository);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocListener<DetailsCubit, DetailsState>(
        listener: (context, state) {
          if (state.status == DetailsStatus.success) {
            Navigator.pop(context, true);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Детали задачи'),
            actions: [
              IconButton(
                onPressed: _onDeleteTap,
                icon: const Icon(Icons.delete),
                tooltip: 'Удалить',
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                BlocBuilder<DetailsCubit, DetailsState>(
                  builder: (context, state) {
                    return TextField(
                      controller: _titleController,
                      decoration: InputDecoration(
                        labelText: 'Название задачи',
                        border: const OutlineInputBorder(),
                        errorText: state.errorMessage,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _onSaveTap,
                    child: const Text('Сохранить'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onSaveTap() {
    final title = _titleController.text.trim();
    _cubit.updateTodo(
      widget.index,
      Todo(
        id: widget.todo.id,
        title: title,
        createdAt: widget.todo.createdAt,
        isDone: widget.todo.isDone,
      ),
    );
  }

  void _onDeleteTap() {
    _cubit.deleteTodo(widget.index);
  }
}
