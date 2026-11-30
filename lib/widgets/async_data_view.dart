import 'package:flutter/material.dart';

/// Shared view wrapper for loading, error retry, empty, and loaded states.
class AsyncDataView extends StatelessWidget {
  final bool isLoading;
  final String? errorMessage;
  final bool isEmpty;
  final String emptyMessage;
  final VoidCallback onRetry;
  final Widget Function() builder;

  const AsyncDataView({
    super.key,
    required this.isLoading,
    required this.errorMessage,
    required this.isEmpty,
    required this.emptyMessage,
    required this.onRetry,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (errorMessage != null && isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.redAccent),
              ),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: onRetry, child: const Text("Retry")),
            ],
          ),
        ),
      );
    }
    if (isEmpty) {
      return Center(child: Text(emptyMessage));
    }
    return builder();
  }
}
