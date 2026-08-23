import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_lesson_2/database/app_repository.dart';
import 'package:todo_lesson_2/settings/settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  static const currentLevelKey = 'currentLevel';
  static const darkThemeKey = 'isDarkTheme';

  final AppRepository _repository;

  SettingsCubit({required bool isDarkTheme, AppRepository? repository})
      : _repository = repository ?? AppRepository(),
        super(
          SettingsState(
            status: SettingsStatus.loading,
            isDarkTheme: isDarkTheme,
            completedLevels: 0,
            totalLevels: 0,
          ),
        );

  Future<void> load() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final levels = _repository.getTodoList();
      final totalLevels = levels.length;
      final initialCompletedLevels =
          levels.where((level) => level.isDone).length;
      final savedLevel = preferences.getInt(currentLevelKey);
      final completedLevels =
          (savedLevel ?? initialCompletedLevels).clamp(0, totalLevels) as int;

      if (savedLevel == null) {
        await preferences.setInt(currentLevelKey, completedLevels);
      }

      emit(
        state.copyWith(
          status: SettingsStatus.success,
          completedLevels: completedLevels,
          totalLevels: totalLevels,
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: SettingsStatus.error));
    }
  }

  Future<void> changeTheme(bool value) async {
    emit(state.copyWith(isDarkTheme: value));
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(darkThemeKey, value);
  }
}
