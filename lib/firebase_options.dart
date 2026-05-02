import 'dart:io';

import 'package:firebase_core/firebase_core.dart';

FirebaseOptions firebaseOptions = Platform.isAndroid
    ? FirebaseOptions(
        apiKey: "AIzaSyB05VCZcvMhHuXcBLSEImaxR3X-UEl0tn4",
        appId: "1:311944290195:android:4c0e7d487b0c66faef9266",
        messagingSenderId: "311944290195",
        projectId: "footwear-50d88",
        storageBucket: "footwear-50d88.firebasestorage.app",
      )
    : FirebaseOptions(
        apiKey: "AIzaSyB05VCZcvMhHuXcBLSEImaxR3X-UEl0tn4",
        appId: "1:311944290195:ios:4c0e7d487b0c66faef9266",
        messagingSenderId: "311944290195",
        projectId: "footwear-50d88",
        storageBucket: "footwear-50d88.firebasestorage.app",
      );
