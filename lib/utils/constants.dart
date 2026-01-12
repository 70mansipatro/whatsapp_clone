import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

/// App Colors
const Color primaryColor = Color(0xFF075E54);
const Color secondaryColor = Color(0xFF25D366);
const Color chatMeColor = Color(0xFFDCF8C6);
const Color chatOtherColor = Color(0xFFFFFFFF);

/// Firebase instances
final FirebaseAuth auth = FirebaseAuth.instance;
final FirebaseFirestore firestore = FirebaseFirestore.instance;
final FirebaseStorage storage = FirebaseStorage.instance;

/// Current user info
User? currentUser = auth.currentUser;

/// Collections
final CollectionReference usersCollection = firestore.collection('users');
final CollectionReference chatsCollection = firestore.collection('chats');
final CollectionReference statusCollection = firestore.collection('status');

/// Misc constants
const double avatarRadius = 24.0;
const double bubbleRadius = 12.0;
const String defaultProfilePic =
    'https://www.gravatar.com/avatar/placeholder?d=mp&s=200';
