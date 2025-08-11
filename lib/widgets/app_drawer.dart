import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:notesproject/cubits/drawer_cubit.dart';
import 'package:notesproject/screens/theme_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        child: ListView(
          children: [
            DrawerHeader(
              child: Center(
                child: Text(
                  "NoteSpark",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    foreground: Paint()
                      ..shader = const LinearGradient(
                        colors: <Color>[
                          Color(0xFFFFC107),
                          Colors.orange,
                          // Mustard color
                        ],
                      ).createShader(Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                context.read<DrawerCubit>().selectItem('home');
                Navigator.pop(context);
              },
              child: ListTile(
                leading: Icon(Icons.home),
                trailing: Text('home'),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ThemeScreen()),
                );
              },
              child: ListTile(
                leading: Icon(Icons.settings),
                trailing: Text('setting'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
