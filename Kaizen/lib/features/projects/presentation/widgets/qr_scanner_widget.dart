import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../../core/constants/app_strings.dart';
import '../providers/project_controller.dart';

/// QR code scanner for joining projects (FR13)
class QrScannerWidget extends ConsumerStatefulWidget {
  const QrScannerWidget({super.key});

  @override
  ConsumerState<QrScannerWidget> createState() => _QrScannerWidgetState();
}

class _QrScannerWidgetState extends ConsumerState<QrScannerWidget> {
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.scanQRCode),
      ),
      body: MobileScanner(
        onDetect: (capture) {
          if (_isProcessing) return;
          final barcodes = capture.barcodes;
          for (final barcode in barcodes) {
            final value = barcode.rawValue;
            if (value != null && value.startsWith('kaizen://join/')) {
              _isProcessing = true;
              final projectId = value.replaceFirst('kaizen://join/', '');
              _joinProject(projectId);
              break;
            }
          }
        },
      ),
    );
  }

  Future<void> _joinProject(String projectId) async {
    final success = await ref
        .read(projectControllerProvider.notifier)
        .joinProject(projectId);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Successfully joined project!')),
        );
        context.pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(ref.read(projectControllerProvider).error.toString()),
            backgroundColor: Colors.red,
          ),
        );
        setState(() => _isProcessing = false);
      }
    }
  }
}
