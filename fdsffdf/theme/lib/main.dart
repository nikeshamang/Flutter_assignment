import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with SingleTickerProviderStateMixin {
  bool isDark = false;
  File? _image;
  final picker = ImagePicker();

  // For container fade animation
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    // Trigger opacity after build
    Future.delayed(Duration(milliseconds: 300), () {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: AnimatedContainer(
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          color: isDark ? Colors.black : Colors.white,
          child: Center(
            child: AnimatedOpacity(
              duration: Duration(milliseconds: 800),
              opacity: _opacity,
              child: AnimatedContainer(
                duration: Duration(milliseconds: 600),
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[900] : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: isDark
                          ? Colors.black.withOpacity(0.6)
                          : Colors.grey.withOpacity(0.3),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 🌓 Theme Toggle Button
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          isDark = !isDark;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? Colors.white : Colors.black,
                      ),
                      child: Text(
                        isDark ? 'Switch to Light Theme' : 'Switch to Dark Theme',
                        style: TextStyle(
                          color: isDark ? Colors.black : Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // 📸 Image Picker Button
                    ElevatedButton(
                      onPressed: pickImage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? Colors.teal : Colors.blueAccent,
                      ),
                      child: Text(
                        'Pick Image from Gallery',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 20),

                    // 🖼️ Show Picked Image
                    _image != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              _image!,
                              height: 180,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Text(
                            '',
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
