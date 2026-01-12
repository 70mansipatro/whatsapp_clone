import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StatusService {
  uploadStatus(String url){
    FirebaseFirestore.instance.collection("status")
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection("items")
        .add({
      "image": url,
      "time": FieldValue.serverTimestamp()
    });
  }
}
