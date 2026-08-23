import 'package:flutter/material.dart';
import 'package:todo_lesson_2/add/add_page.dart';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_lesson_2/database/todo.dart';
import 'package:todo_lesson_2/details/details_page.dart';
import 'package:todo_lesson_2/home/home_cubit.dart';
import 'package:todo_lesson_2/home/home_state.dart';
import 'package:todo_lesson_2/settings/settings_page.dart';

class MyHomePage extends StatefulWidget {
  final bool isDarkTheme;
  final Function(bool) onThemeChanged;
  final HomeCubit cubit;

  const MyHomePage({super.key, required this.cubit, required this.isDarkTheme, required this.onThemeChanged});

  //создать состояние - выделить память для stateful виджет
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Todo> _todoList = [];
  late HomeCubit cubit;

  void _incrementCounter() {
    setState(() {
      //_counter++;
    });
  }

  //создание в памяти - виджет появляется в оперативной памяти
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //Запускать таймеры, анимации
    //Инициализорвать свойства
    //Подгружать данные с сети, с локального хранилища
    print("Home Page - initState");

    cubit = widget.cubit;
    _todoList = cubit.getTodoList();
    
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    //при обновлении тем, языков и т.д. (глобальные изменения)
    print("Home Page - didChangeDepencies");
  }

  //рисует интерфейс с готовыми данными
  @override
  Widget build(BuildContext context) {
    print("Home Page - build");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Мои задачи"),
        actions: [IconButton(onPressed: _onSettingsTap, icon: Icon(Icons.settings))],
      ),
      body: BlocBuilder<HomeCubit, HomeState> (
        builder: (context, state) {
          if (state.status == .empty) {
            return const Center(
              child: Text("У вас еще нет задач!"),
            );
          } else  {
            return Center(
              child: ListView.builder(
                itemCount: _todoList.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_todoList[index].title),
                    onTap: () => _onTodoTap(index),
                  );
                }
                ),
            );
          }
        }
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _onAddTap,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  void _onAddTap() async {
    final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => AddPage()));
    if (result != null) {
      print("$result");
    }
  }

  void _onSettingsTap() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SettingsPage(
          isDarkTheme: widget.isDarkTheme,
          onThemeChanged: widget.onThemeChanged,
          repository: cubit.repository,
        ),
      ),
    );
  }

  Future<void> _onTodoTap(int index) async {
    final isChanged = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DetailsPage(
          index: index,
          todo: _todoList[index],
          repository: cubit.repository,
        ),
      ),
    );

    if (isChanged == true && mounted) {
      setState(() {
        _todoList = cubit.getTodoList();
      });
    }
  }

  @override
  void didUpdateWidget(covariant MyHomePage oldWidget) {
    // TODO: implement didUpdateWidget
    super.didUpdateWidget(oldWidget);
    //обновить свойства в дочерних виджетах
    print("Home Page didUpdateWidget");
  }

  @override
  void deactivate() {
    // TODO: implement deactivate
    super.deactivate();
    //ничего не делается
    print("Home Page - deactivate");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    //таймеры выключать
    //слушателей (controller) выключать
    //слушатели (stream)
    print("Home Page - dispose");
  }
}

extension on Random {
  void nextInt(int length) {}
}
