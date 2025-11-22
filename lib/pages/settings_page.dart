import 'package:flutter/material.dart';
import 'about_page.dart';
class SettingsPage extends StatelessWidget {
  final ThemeMode themeMode;
  final Function(ThemeMode) onThemeChanged;

  const SettingsPage({
    super.key,
    required this.themeMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    double position = switch (themeMode) {
      ThemeMode.system => 0,
      ThemeMode.light  => 1,
      ThemeMode.dark   => 2,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text("Настройки"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Тема приложения",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Slider(
              value: position,
              min: 0,
              max: 2,
              divisions: 2,
              label: switch (position.round()) {
                0 => "Системная",
                1 => "Светлая",
                2 => "Тёмная",
                _ => "",
              },
              onChanged: (value) {
                int v = value.round();
                switch (v) {
                  case 0: onThemeChanged(ThemeMode.system); break;
                  case 1: onThemeChanged(ThemeMode.light); break;
                  case 2: onThemeChanged(ThemeMode.dark); break;
                }
              },
            ),

            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Системная"),
                Text("Светлая"),
                Text("Тёмная"),
              ],
            ),

            const SizedBox(height: 40),

            const Divider(height: 40),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text("О приложении"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
