import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_lesson_2/database/app_repository.dart';
import 'package:todo_lesson_2/database/todo.dart';
import 'package:todo_lesson_2/home/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final AppRepository repository;

  HomeCubit({AppRepository? repository})
      : repository = repository ?? AppRepository(),
        super(HomeState(todoList: [], status: .isLoading));

  List<Todo> getTodoList() {
    final todoList = repository.getTodoList();

    if (todoList.isEmpty) {
      emit(state.copyWith(todoList: todoList, status: .empty));
    } else {
      emit(state.copyWith(todoList: todoList, status: .success));
    }
    return todoList;
  }
}
