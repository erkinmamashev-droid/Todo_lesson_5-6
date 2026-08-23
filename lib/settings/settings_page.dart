import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_lesson_2/database/app_repository.dart';
import 'package:todo_lesson_2/settings/settings_cubit.dart';
import 'package:todo_lesson_2/settings/settings_state.dart';

class SettingsPage extends StatelessWidget {
  final bool isDarkTheme;
  final ValueChanged<bool> onThemeChanged;
  final AppRepository repository;

  const SettingsPage({
    super.key,
    required this.isDarkTheme,
    required this.onThemeChanged,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SettingsCubit(
        isDarkTheme: isDarkTheme,
        repository: repository,
      )..load(),
      child: BlocListener<SettingsCubit, SettingsState>(
        listenWhen: (previous, current) =>
            previous.isDarkTheme != current.isDarkTheme,
        listener: (_, state) => onThemeChanged(state.isDarkTheme),
        child: const _SettingsView(),
      ),
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Ваш прогресс', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: state.status == SettingsStatus.loading
                      ? const SizedBox(
                          height: 128,
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : state.status == SettingsStatus.error
                          ? const SizedBox(
                              height: 128,
                              child: Center(
                                child: Text('Не удалось загрузить прогресс'),
                              ),
                            )
                          : _LevelProgress(state: state, colors: colors),
                ),
              ),
              const SizedBox(height: 24),
              Text('Приложение', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Card(
                child: SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Тёмная тема'),
                  subtitle: const Text('Переключить тему приложения'),
                  value: state.isDarkTheme,
                  onChanged: context.read<SettingsCubit>().changeTheme,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LevelProgress extends StatelessWidget {
  final SettingsState state;
  final ColorScheme colors;

  const _LevelProgress({required this.state, required this.colors});

  @override
  Widget build(BuildContext context) {
    final percent = (state.progress * 100).round();

    return Row(
      children: [
        SizedBox(
          height: 104,
          width: 104,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 104,
                width: 104,
                child: CircularProgressIndicator(
                  value: state.progress,
                  strokeWidth: 10,
                  backgroundColor: colors.secondaryContainer,
                  color: colors.primary,
                ),
              ),
              Text('$percent%', style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Уровни', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                '${state.completedLevels} из ${state.totalLevels} пройдено',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: state.progress,
                  minHeight: 10,
                  backgroundColor: colors.secondaryContainer,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
