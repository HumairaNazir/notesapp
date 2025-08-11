import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/theme_cubit.dart';

class ThemeScreen extends StatefulWidget {
  const ThemeScreen({super.key});

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Theme Settings")),
      body: Center(
        child: SwitchListTile(
          title: const Text("Dark Mode"),
          value: context.watch<ThemeCubit>().state == ThemeMode.dark,
          onChanged: (value) {
            context.read<ThemeCubit>().toggleTheme();
          },
          secondary: const Icon(Icons.dark_mode),
        ),
      ),
    );
  }
}
