import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../services/proof_service.dart';
import 'package:provider/provider.dart';
import 'dart:typed_data';

class ProofUploadPage extends StatefulWidget {
  @override
  State<ProofUploadPage> createState() => _ProofUploadPageState();
}

class _ProofUploadPageState extends State<ProofUploadPage> {
  XFile? _file;
  final picker = ImagePicker();
  bool _uploading = false;

  Future<void> _pick() async {
    final f = await picker.pickImage(source: ImageSource.gallery, maxWidth: 1200);
    if (f == null) return;
    setState(()=> _file = f);
  }

  Future<void> _upload() async {
    if (_file == null) return;
    setState(()=> _uploading = true);
    final bytes = await _file!.readAsBytes();
    final svc = Provider.of<ProofService>(context, listen: false);
    // Note: ProofService.uploadProofBytes expects bytes and will upload to Firebase Storage
    try {
      await svc.uploadProofBytes('anonymous', 'demoChallenge', bytes);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Uploaded')));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upload failed: \$e')));
    } finally {
      setState(()=> _uploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Upload Proof'), backgroundColor: Color(0xFF0E0E0E)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton.icon(onPressed: _pick, icon: Icon(Icons.photo), label: Text('Pick photo')),
            SizedBox(height: 12),
            if (_file != null) Image.file(File(_file!.path), height: 200),
            SizedBox(height: 12),
            ElevatedButton(onPressed: _upload, child: Text(_uploading ? 'Uploading...' : 'Upload')),
          ],
        ),
      ),
    );
  }
}