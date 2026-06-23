import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/news_cubit.dart';
import 'pages/news_page.dart';
import 'services/news_service.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => NewsCubit(
        NewsService(),
      ),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewsPage(),
    );
  }
}