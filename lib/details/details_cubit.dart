import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_lesson_2/database/app_repository.dart';
import 'package:todo_lesson_2/database/todo.dart';
import 'package:todo_lesson_2/details/details_state.dart';

class DetailsCubit extends Cubit<DetailsState> {
  final AppRepository _repository;

  DetailsCubit(this._repository) : super(const DetailsState());

  void updateTodo(int index, Todo todo) {
    try {
      _repository.updateTodo(index, todo);
      emit(state.copyWith(status: DetailsStatus.success));
    } catch (error) {
      emit(
        state.copyWith(
          status: DetailsStatus.error,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  void deleteTodo(int index) {
    _repository.deleteTodo(index);
    emit(state.copyWith(status: DetailsStatus.success));
  }
}
