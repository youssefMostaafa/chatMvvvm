import 'package:chatappmvvm/database/data_base.dart';
import 'package:chatappmvvm/database/model_user.dart';
import 'package:chatappmvvm/register/register_navigator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterViewModel extends ChangeNotifier{
 late RegisterNavigator navigator;
  void register(String email, String password,String name) async {
    try {
      navigator.showLoading();
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password:  password,
      );
      MyUser user =MyUser(email: email, name: name, id: credential.user!.uid!);
      DatabaseUtlis.addUser(user);
      navigator.hideLoading();
      navigator.showMessage('Register Succesfully',user);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        navigator.hideLoading();
        navigator.showMessageE('The password provided is too weak.');
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        navigator.hideLoading();
        navigator.showMessageE('The account already exists for that email.');
        print('The account already exists for that email.');
      }
    } catch (e) {
      navigator.hideLoading();
      navigator.showMessageE(e.toString());
      print(e);
    }
  }
}