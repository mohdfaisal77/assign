import 'package:asign/home/bloc/home_bloc.dart';
import 'package:asign/home/bloc/home_event.dart';
import 'package:asign/home/home_screen.dart';
import 'package:asign/repository/repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  final ApiRepository repository= ApiRepository();


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    home: BlocProvider(
      create: (_) => HomeBloc(ApiRepository())..add(FetchPosts()),
      child: HomeScreen(),
    )
      
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}
