import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'scan_viewmodel.dart';

class ScanPage extends ConsumerWidget {
  const ScanPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the view model state if needed, though here we mostly trigger actions
    final state = ref.watch(scanViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Scan Barcode')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (state.isLoading) const CircularProgressIndicator(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Mock scanning for now
                ref
                    .read(scanViewModelProvider.notifier)
                    .onBarcodeScanned('1234567890123');
              },
              child: const Text('Simulate Scan'),
            ),
            const SizedBox(height: 20),
            const Text('Camera View Placeholder'),
          ],
        ),
      ),
    );
  }
}
