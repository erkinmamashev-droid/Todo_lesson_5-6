import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  final bool isDarkTheme;
  final ValueChanged<bool> onThemeChanged;

  const SettingsPage({
    super.key,
    required this.isDarkTheme,
    required this.onThemeChanged,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late bool _isDarkTheme;

  @override
  void initState() {
    super.initState();
    _isDarkTheme = widget.isDarkTheme;
  }

  Future<void> _saveTheme(bool value) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool('isDarkTheme', value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: SwitchListTile(
            title: const Text('Тёмная тема'),
            subtitle: const Text('Переключить тему приложения'),
            value: _isDarkTheme,
            onChanged: (value) {
              setState(() => _isDarkTheme = value);
              _saveTheme(value);
              widget.onThemeChanged(value);
            },
          ),
        ),
      ),
    );
  }
}
