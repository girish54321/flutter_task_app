import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_app/bloc/stock_data_bloc.dart';
import 'package:flutter_task_app/homeMainScreen/main_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => StockDataBloc())],
      child: MaterialApp(title: 'Flutter Demo', home: MainHomeScreen()),
    );
  }
}
