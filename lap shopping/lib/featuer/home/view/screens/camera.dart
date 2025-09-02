import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Camera extends StatelessWidget {
  Camera({super.key});
  final ImagePicker picker = ImagePicker();
  File? imagefile;

  addImage()async {
    var image = await picker.pickImage(source: ImageSource.camera);
    imagefile = File(image!.path);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Camera"),
      ),
      backgroundColor: Colors.white,
      body:  Column(
        children: [
          IconButton(
            onPressed: () => addImage(),
            icon: Icon(Icons.camera_alt),
          ),
          imagefile==null?Icon(Icons.image):
          Image.file( imagefile!),
        ],
      ),

    );
  }
}
