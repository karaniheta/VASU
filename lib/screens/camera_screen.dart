import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'home_screen.dart'; // Ensure this matches your filename

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  final TextRecognizer _textRecognizer = TextRecognizer();
  bool _isProcessing = false;
  String _currentMolecule = "calcium";

  Future<void> _pickAndProcessImage(ImageSource source) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);

    if (image == null) return;

    setState(() => _isProcessing = true);

    try {
      final inputImage = InputImage.fromFilePath(image.path);
      final RecognizedText recognizedText = await _textRecognizer.processImage(inputImage);

      if (recognizedText.text.isNotEmpty) {
        String rawWord = recognizedText.text.split(RegExp(r'\s+')).first;
        String cleanWord = rawWord.toLowerCase().trim().replaceAll(RegExp(r'[^a-z0-9]'), '');

        setState(() {
          _currentMolecule = cleanWord;
        });

        if (mounted) {
          _show3DModelSheet(context);
        }
      } else {
        _showError("No text found. Try focusing on the word!");
      }
    } catch (e) {
      _showError("Scanning Error: $e");
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  void _show3DModelSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                _currentMolecule.toUpperCase(),
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xff7A1E1E)),
              ),
            ),
            Expanded(
              child: ModelViewer(
                key: ValueKey(_currentMolecule),
                src: 'https://my-fastapi-models.vercel.app/search/$_currentMolecule',
                alt: "3D model of $_currentMolecule",
                ar: true,
                autoRotate: true,
                cameraControls: true,
                backgroundColor: const Color(0xffFAF6F0),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 30, top: 10),
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
                label: const Text("Close Preview"),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff7A1E1E), foregroundColor: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: const Color(0xff7A1E1E)));
  }

  @override
  void dispose() {
    _textRecognizer.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAF6F0),
      appBar: AppBar(
        backgroundColor: const Color(0xffFAF6F0),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xff7A1E1E)),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          },
        ),
        title: const Text("Molecule Scanner", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Color(0xff7A1E1E))),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            
            Container(
              height: 500,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(20)),
              child: Stack(
                children: [
                  if (_isProcessing) const Center(child: CircularProgressIndicator(color: Colors.orange)),
                  Center(
                    child: Container(
                      height: 140,
                      width: 160,
                      decoration: BoxDecoration(border: Border.all(width: 2, color: Colors.orange), borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 
                  Column(
                    children: [
                      const Text("Photo", style: TextStyle(color: Color(0xff7A1E1E), fontSize: 16, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 15),
                      GestureDetector(
                        onTap: _isProcessing ? null : () => _pickAndProcessImage(ImageSource.gallery),
                        child: Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(12),
                            image: const DecorationImage(
                              image: NetworkImage("https://cdn-icons-png.flaticon.com/512/3342/3342137.png"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  
                  Column(
                    children: [
                      const Text("Document", style: TextStyle(color: Color(0xff7A1E1E), fontSize: 16, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 15),
                      GestureDetector(
                        onTap: _isProcessing ? null : () => _pickAndProcessImage(ImageSource.camera),
                        child: Container(
                          height: 85,
                          width: 85,
                          decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                          child: const Icon(Icons.camera_alt, color: Colors.white, size: 45),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}