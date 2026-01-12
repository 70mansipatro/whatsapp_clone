import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {
  final _db = FirebaseFirestore.instance;
  final _uid = FirebaseAuth.instance.currentUser!.uid;

  sendMessage(String chatId, String msg) {
    _db.collection("chats").doc(chatId).collection("messages").add({
      "text": msg,
      "sender": _uid,
      "seen": false,
      "time": FieldValue.serverTimestamp()
    });
  }
}
