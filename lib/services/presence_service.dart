import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PresenceService {
  final uid = FirebaseAuth.instance.currentUser!.uid;

  setOnline(bool online){
    FirebaseFirestore.instance.collection("users").doc(uid).update({
      "isOnline": online,
      "lastSeen": FieldValue.serverTimestamp()
    });
  }
}
