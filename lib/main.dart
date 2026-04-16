import 'package:flutter/material.dart';
import 'package:flutter_stocks/pages/all_stacks_page.dart';
import 'package:flutter_stocks/pages/company_page.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stocks Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MaterialApp.router(
        routerConfig: GoRouter(
          initialLocation: "/",
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => AllStacksPage(),
              routes: [
                GoRoute(
                  path: 'company',
                  builder: (context, state) => CompanyPage(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
