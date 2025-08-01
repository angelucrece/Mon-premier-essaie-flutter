import 'package:essaie1/screens/guest/Auth.dart';
import 'package:essaie1/screens/guest/Guest.dart';
import 'package:essaie1/screens/guest/Password.dart';
import 'package:essaie1/screens/guest/Term.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Fichier généré

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp( MyApp());
}



class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FORMULAIRE',
      // Le titre est utilisé par le système d'exploitation, par exemple.
      home: GuestScreens(),
      // C'est une bonne pratique d'ajouter un thème, même simple.

    );
  }
  }

