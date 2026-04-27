import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_theme.dart';
import 'core/router.dart';
import 'providers/auth_provider.dart';

void main() {
  runApp(const ImoApp());
}

class ImoApp extends StatelessWidget {
  const ImoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider()..bootstrap(),
      child: Builder(
        builder: (ctx) {
          final auth = ctx.watch<AuthProvider>();
          final router = buildRouter(auth);
          return MaterialApp.router(
            title: 'IMO System',
            theme: AppTheme.light(),
            routerConfig: router,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
