enum SettingsStatus { loading, success, error }

class SettingsState {
  final SettingsStatus status;
  final bool isDarkTheme;
  final int completedLevels;
  final int totalLevels;

  const SettingsState({
    required this.status,
    required this.isDarkTheme,
    required this.completedLevels,
    required this.totalLevels,
  });

  double get progress =>
      totalLevels == 0 ? 0 : completedLevels / totalLevels;

  SettingsState copyWith({
    SettingsStatus? status,
    bool? isDarkTheme,
    int? completedLevels,
    int? totalLevels,
  }) {
    return SettingsState(
      status: status ?? this.status,
      isDarkTheme: isDarkTheme ?? this.isDarkTheme,
      completedLevels: completedLevels ?? this.completedLevels,
      totalLevels: totalLevels ?? this.totalLevels,
    );
  }
}
