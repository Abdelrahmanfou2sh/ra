import 'package:flutter/material.dart';
import 'package:s/core/routes/app_router.dart';
import 'package:s/core/theme/app_theme.dart';

void main() {
  runApp(
    MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: AppRouter.router,
    ),
  );
}
