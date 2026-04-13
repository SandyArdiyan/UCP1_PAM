import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statemanagement/auth/login.dart';
import 'package:statemanagement/bloc/auth/auth_bloc.dart';
import 'package:statemanagement/bloc/cuaca/cuaca_bloc.dart';
import 'package:statemanagement/mainui/home.dart';
import 'package:statemanagement/page/cuaca_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => AuthBloc()),
        BlocProvider<CuacaBloc>(create: (_) => CuacaBloc()),
      ],
      child: MaterialApp(
        title: 'BloC State Management App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)
        ),
        initialRoute: '/login',
        routes: {
          '/login': (context) => LoginPage(),
          '/home': (context) => HomePage(),
          '/cuaca': (context) => CuacaPage(),
        },
      ),
    );
  }
}