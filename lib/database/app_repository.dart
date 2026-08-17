import 'package:todo_lesson_2/database/app_database.dart';
import 'package:todo_lesson_2/database/todo.dart';

class AppRepository {
  final AppDatabase _database;

  AppRepository({AppDatabase? database}) : _database = database ?? AppDatabase();

  List<Todo> getTodoList() => _database.getTodoList();

  void updateTodo(int index, Todo todo) => _database.updateTodo(index, todo);

  void deleteTodo(int index) => _database.deleteTodo(index);
}
