import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/theme_controller.dart';
import 'package:southsea_cinema/widgets/cinema_button.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';

const String prefName = 'user_name';
const String prefEmail = 'user_email';
const String prefNewsletter = 'user_newsletter';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() {
    return _SettingsViewState();
  }
}

class _SettingsViewState extends State<SettingsView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  bool _newsletter = false;
  String _message = '';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final SharedPreferencesAsync prefs = SharedPreferencesAsync();
    final String? name = await prefs.getString(prefName);
    final String? email = await prefs.getString(prefEmail);
    final bool? newsletter = await prefs.getBool(prefNewsletter);
    if (!mounted) {
      return;
    }
    setState(() {
      _nameController.text = name ?? '';
      _emailController.text = email ?? '';
      _newsletter = newsletter ?? false;
    });
  }

  Future<void> _saveProfile() async {
    final SharedPreferencesAsync prefs = SharedPreferencesAsync();
    await prefs.setString(prefName, _nameController.text.trim());
    await prefs.setString(prefEmail, _emailController.text.trim());
    await prefs.setBool(prefNewsletter, _newsletter);
    if (!mounted) {
      return;
    }
    setState(() {
      _message = 'Settings saved';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(appTitle)),
      drawer: const NavDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SwitchListTile(
              key: const Key('dark_mode'),
              title: const Text('Dark mode'),
              value: themeMode.value == ThemeMode.dark,
              onChanged: (bool value) {
                setState(() {
                  setDarkMode(value);
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Full name'),
            ),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email address'),
            ),
            SwitchListTile(
              key: const Key('newsletter'),
              title: const Text('Email news'),
              value: _newsletter,
              onChanged: (bool value) {
                setState(() {
                  _newsletter = value;
                });
              },
            ),
            CinemaButton(label: 'Save Settings', onPressed: _saveProfile),
            const SizedBox(height: 8),
            Text(_message),
          ],
        ),
      ),
    );
  }
}
