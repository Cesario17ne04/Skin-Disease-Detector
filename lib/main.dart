import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const SkinDetectorApp());
}

class SkinDetectorApp extends StatelessWidget {
  const SkinDetectorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: ' Childhood Skin  Check',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1B7F5C),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Uint8List? _imageBytes; // the chosen photo; null means none yet
  String? _label; // disease name, e.g. "Scabies"
  double? _confidence; // a number from 0.0 to 1.0
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final XFile? file = await _picker.pickImage(
      source: source,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 90,
    );
    if (file == null) return; // user cancelled

    final bytes = await file.readAsBytes();
    setState(() {
      _imageBytes = bytes;
      _label = 'Scabies (fake result)';
      _confidence = 0.82;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skin Check')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Decision-support only. This is not a diagnosis. '
                  'Always use clinical judgement and refer when unsure.',
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: _imageBytes == null
                    ? const Text('No photo yet')
                    : Image.memory(_imageBytes!),
              ),
            ),
            if (_label != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _label!,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Confidence: ${(_confidence! * 100).toStringAsFixed(0)}%',
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.photo_camera),
                    label: const Text('Take photo'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Choose photo'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
