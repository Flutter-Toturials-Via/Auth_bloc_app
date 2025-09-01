import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('This is home page'),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: () {
                context.pop();
              },
              child: Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}
