import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CameraScreen extends StatefulWidget {
  final String chatId;   // jis chat me image bhejni hai
  const CameraScreen({super.key, required this.chatId});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  File? _image;
  bool _loading = false;

  final picker = ImagePicker();

  // 📸 Open Camera
  Future pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.camera, imageQuality: 70);

    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  // ☁ Upload to Firebase
  Future uploadImage() async {
    if (_image == null) return;

    setState(() => _loading = true);

    final fileName = DateTime.now().millisecondsSinceEpoch.toString();
    final ref = FirebaseStorage.instance.ref("chat_images/$fileName.jpg");

    await ref.putFile(_image!);
    final imageUrl = await ref.getDownloadURL();

    await FirebaseFirestore.instance
        .collection("chats")
        .doc(widget.chatId)
        .collection("messages")
        .add({
      "type": "image",
      "image": imageUrl,
      "sender": FirebaseAuth.instance.currentUser!.uid,
      "seen": false,
      "time": FieldValue.serverTimestamp(),
    });

    setState(() => _loading = false);
    Navigator.pop(context); // back to chat
  }

  @override
  void initState() {
    super.initState();
    pickImage(); // screen open hote hi camera open
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Camera")),
      body: Center(
        child: _image == null
            ? const CircularProgressIndicator()
            : Column(
          children: [
            Expanded(
              child: Image.file(_image!, fit: BoxFit.cover),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.white, size: 30),
                  onPressed: pickImage,
                ),
                _loading
                    ? const CircularProgressIndicator()
                    : FloatingActionButton(
                  onPressed: uploadImage,
                  child: const Icon(Icons.send),
                ),
              ],
            ),
            const SizedBox(height: 20)
          ],
        ),
      ),
    );
  }
}
