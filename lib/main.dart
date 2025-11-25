import 'package:chatappmvvm/add_room/addromm_screen.dart';
import 'package:chatappmvvm/provider/user_provider.dart';
import 'package:chatappmvvm/register/register_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'chat/chatScreen.dart';
import 'firebase_options.dart';
import 'home_screen/home_screen.dart';
import 'login/login_screen.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(ChangeNotifierProvider(
      create: (context) => UserProvider(),
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var userProvider=Provider.of<UserProvider>(context);
    return MaterialApp(
      initialRoute:  userProvider.user==null?
      LoginScreen.routeName:HomeScreen.routeName,
      routes: {
        RegisterScreen.routeName:(context)=>RegisterScreen(),
        LoginScreen.routeName:(context)=>LoginScreen(),
        HomeScreen.routeName:(context)=>HomeScreen(),
        AddRoom.routeName:(context)=>AddRoom(),
        ChatScreen.routeName:(context)=>ChatScreen()
      },
    );
  }
}
