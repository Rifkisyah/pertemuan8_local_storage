import 'package:flutter/material.dart';
import 'package:pertemuan8_local_storage/providers/username_provider.dart';
import 'package:pertemuan8_local_storage/screens/settings.dart';
import 'package:pertemuan8_local_storage/providers/theme_provider.dart';
import 'package:pertemuan8_local_storage/screens/home.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => UsernameProvider()..loadUsername()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          return MaterialApp(
            theme: ThemeData.light(useMaterial3: true),
            darkTheme: ThemeData.dark(useMaterial3: true),
            themeMode: theme.themeMode,
            debugShowCheckedModeBanner: false,
            title: 'Theme Provider',
            home: Home(),
          );
        },
      ),
    ),
  );
}

