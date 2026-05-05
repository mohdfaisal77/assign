import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:asign/home/home_screen.dart';
import 'package:asign/home/bloc/home_bloc.dart';
import 'package:asign/home/bloc/home_event.dart';
import 'package:asign/repository/repo.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets("App loads and displays posts", (tester) async {
    final repository = ApiRepository();

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => HomeBloc(repository)..add(FetchPosts()),
          child: const HomeScreen(),
        ),
      ),
    );

    // Wait for API call + UI rendering
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Check loading disappears
    expect(find.byType(CircularProgressIndicator), findsNothing);

    // Check list appears
    expect(find.byType(ListView), findsOneWidget);

    // Check items exist
    expect(find.byType(ListTile), findsWidgets);
  });
}