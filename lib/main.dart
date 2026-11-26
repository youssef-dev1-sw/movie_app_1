import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_app_1/appbage/views/moviebage.dart';
import 'package:movie_app_1/auth/providers/auth_provider.dart';
import 'package:movie_app_1/auth/views/login_bage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://zqbswfxpzrbvibcvjvqn.supabase.co",
    publishableKey: "sb_publishable_rgJTaU1zmo5kkmkQ3e8goA_s_qe9HcU",
  );
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    final isLogged = ref.watch(isLoggedProvider);
    return MaterialApp(
      home: isLogged.when(
        data: (data) {
          return data ? Moviebage() : LoginPage();
        },
        error: (error, stackTrace) {
          return Text(error.toString());
        },
        loading: () {
          return Center(child: CircularProgressIndicator(color: Colors.red));
        },
      ),
    );
  }
}
