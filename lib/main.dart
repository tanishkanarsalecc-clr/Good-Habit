import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'theme.dart';
import 'storage.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.init();

  final storage = Storage();
  await storage.init();

  runApp(
    MultiProvider(
      providers: [

        // Theme Provider
        ChangeNotifierProvider(
          create: (_) => AppTheme(),
        ),

        ChangeNotifierProvider(
          create: (_) {
            final storage = Storage();
            storage.init();
            return storage;
          },
        ),
        // Storage Provider (FIXED)

      ],

      child: HabitApp(
        storage: storage,
      ),
    ),
  );
}