// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'config/theme/app_theme.dart';
import 'infrastructure/datasources/giphy_datasource_impl.dart';
import 'infrastructure/repositories/giphy_repository_impl.dart';
import 'presentation/providers/chat_provider.dart';
import 'presentation/screens/chat_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Inyección de dependencias (DDD: infraestructura → dominio → presentación)
    final datasource = GiphyDatasourceImpl();
    final repository = GiphyRepositoryImpl(datasource: datasource);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ChatProvider(giphyRepository: repository),
        ),
      ],
      child: MaterialApp(
        title: 'GiphyChat',
        debugShowCheckedModeBanner: false,
        theme: AppTheme().getTheme(),
        home: const ChatScreen(),
      ),
    );
  }
}
