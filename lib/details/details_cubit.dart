import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_lesson_2/database/app_repository.dart';
import 'package:todo_lesson_2/database/todo.dart';

class DetailsCubit extends Cubit<bool> {
  final AppRepository _repository;

  DetailsCubit(this._repository) : super(false);

  void updateTodo(int index, Todo todo) {
    _repository.updateTodo(index, todo);
    emit(true);
  }

  void deleteTodo(int index) {
    _repository.deleteTodo(index);
    emit(true);
  }
}
