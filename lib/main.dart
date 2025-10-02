import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:we_grad_project/screens/introScreen.dart';
import 'package:we_grad_project/screens/login.dart';
import 'package:we_grad_project/screens/userScreens/userHome.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // collectionUser.add({
  //
  //   'name':"mariam",
  //   'email':'mariam@gmail.com',
  //   'password':'Ma12345.'
  // });
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(FirstApp());
}

class FirstApp extends StatefulWidget {
  const FirstApp({super.key});

  @override
  State<FirstApp> createState() => _FirstAppState();
}

class _FirstAppState extends State<FirstApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home:IntroScreen());
  }
}
