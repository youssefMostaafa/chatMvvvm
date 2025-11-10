import 'package:chatappmvvm/database/data_base.dart';
import 'package:chatappmvvm/database/model_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier{
   MyUser? user ;
  User? firebaseUser;
  UserProvider(){
    firebaseUser=FirebaseAuth.instance.currentUser!;
    inintUser();
  }

  void inintUser()async{
    if(firebaseUser!=null){
      user=await DatabaseUtlis.getUser(firebaseUser?.uid??'');
    }
  }
}