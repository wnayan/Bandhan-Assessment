import 'dart:developer';
import 'dart:io';
import 'package:bandhan_agritech_assesment/api_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
// import 'api_service.dart';

class DetectionScreen extends StatefulWidget {
  const DetectionScreen({super.key});

  @override
  State<DetectionScreen> createState() => _DetectionScreenState();
}

class _DetectionScreenState extends State<DetectionScreen> {
  File? _imageFile;
  bool _isLoading = false;
  List<dynamic> _detections = [];

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
        _detections = [];
        log("add image succefully");
      });
    }
  }


Future<void> _analyzeImage() async {
  if (_imageFile == null) return;

  setState(() => _isLoading = true);
  log("Image File: ${_imageFile!.path}");

  try {
    log("Calling API...");
    final detections = await ApiService.predict(_imageFile!);
    log("API returned: $detections");

    setState(() {
      _isLoading = false;
      _detections = detections;
    });

    for (var detection in detections) {
      debugPrint('Detected ${detection['name']} (${detection['confidence']})');
    }
  } catch (e) {
    setState(() => _isLoading = false);
    log("Error in analyzeImage: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: ${e.toString()}')),
    );
  }
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Object Detection',
          style: GoogleFonts.poppins(
            fontSize: 25,
            color: Colors.blue,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_imageFile != null) Image.file(_imageFile!, height: 200),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    _pickImage(ImageSource.gallery);
                  },
                  child: Container(
                    height: MediaQuery.of(context).size.width - 280,
                    width: MediaQuery.of(context).size.width - 280,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color.fromARGB(255, 89, 155, 208),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.photo,
                            size: 25,
                            color: Color.fromARGB(255, 89, 155, 208),
                          ),
                          Text(
                            "Gallery",
                            style: GoogleFonts.poppins(
                              color: Color.fromARGB(255, 89, 155, 208),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                InkWell(
                  onTap: () {
                    _pickImage(ImageSource.camera);
                  },
                  child: Container(
                    height: MediaQuery.of(context).size.width - 280,
                    width: MediaQuery.of(context).size.width - 280,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color.fromARGB(255, 89, 155, 208),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.camera_alt,
                            size: 25,
                            color: Color.fromARGB(255, 89, 155, 208),
                          ),
                          Text(
                            "Camera",
                            style: GoogleFonts.poppins(
                              color: Color.fromARGB(255, 89, 155, 208),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ElevatedButton(
            //   onPressed: _imageFile == null ? null : _analyzeImage,
            //   child: const Text('Analyze'),
            // ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Material(
                color: Color.fromARGB(255, 156, 194, 224),

                borderRadius: BorderRadius.circular(20),

                child: InkWell(
                  splashColor: Color.fromARGB(255, 27, 140, 226),
                  highlightColor: Color.fromARGB(255, 46, 152, 232),
                  onTap: () {
                    print("submit");
                    _analyzeImage();
                    print("image send succefully");
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    height: 50,
                    width: MediaQuery.of(context).size.width - 200,
                    decoration: BoxDecoration(
                      // color: Color.fromARGB(255, 156, 194, 224),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        "Analyze",
                        style: GoogleFonts.poppins(
                          color: const Color.fromRGBO(255, 255, 255, 1),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (_isLoading) const CircularProgressIndicator(),
            if (_detections.isNotEmpty)
              Column(
                children: _detections.map((det) {
                  return ListTile(
                    title: Text("Object: ${det['name']}"),
                    subtitle: Text(
                      "Confidence: ${(det['confidence'] * 100).toStringAsFixed(2)}%",
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }
}
