import 'package:asign/home/bloc/home_bloc.dart';
import 'package:asign/repository/repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/home_event.dart';
import 'bloc/home_state.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  title: Text("Home Screen"),
),
      body: BlocBuilder<HomeBloc, HomeState>(
    builder: (context, state) {
      if (state is PostLoading) {
        return Center(child: CircularProgressIndicator());
      } else if (state is PostLoaded) {
        return ListView.builder(
          itemCount: state.posts.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(state.posts[index].title),
              subtitle: Text(state.posts[index].body),

            );
          },
        );
      } else if (state is PostError)  {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Error: ${state.message}"),
              ElevatedButton(
                onPressed: () {
                  context.read<HomeBloc>().add(FetchPosts());
                },
                child: Text("Retry"),
              ),
            ],
          );
        // return Center(child: Text(state.message));
      }
      return Center(child: Text("Press button"));
    },
    ),
    );

  }
}
