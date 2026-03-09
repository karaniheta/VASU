import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'camera_screen.dart'; // This is where your CameraScreen code lives

class My3DModelPage extends StatefulWidget {
  @override
  State<My3DModelPage> createState() => _My3DModelPageState();
}

class _My3DModelPageState extends State<My3DModelPage> {
  String moleculeName = "calcium";

  Future<void> _scanNewModel() async {
   
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CameraScreen()),
    );

   
    if (result != null && result is String) {
      setState(() {
        
        moleculeName = result.toLowerCase().trim().replaceAll(RegExp(r'[^a-z0-9]'), '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Viewing: ${moleculeName.toUpperCase()}"),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: _scanNewModel,
          )
        ],
      ),
      body: ModelViewer(
        key: ValueKey(moleculeName), 
        backgroundColor: Colors.grey,
       
        src: 'https://my-fastapi-models.vercel.app/search/$moleculeName', 
        alt: "3D model of $moleculeName",
        ar: true,
        arModes: ['scene-viewer'],
        autoRotate: true,
        cameraControls: true,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _scanNewModel,
        label: const Text("Scan Text"),
        icon: const Icon(Icons.camera),
      ),
    );
  }
}