import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/splash_provider.dart';

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Trigger splash provider logic
    ref.read(splashProvider);

    return Scaffold(
      body: Center(
        child: Text(
          'My Application',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
