import 'package:chatappmvvm/login/login_navgator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import '../database/data_base.dart';

class LoginViewModel extends ChangeNotifier{
   late NavigatorLogin nav;
  void clickLogin(String emailAddress ,String password)async{
    try {
      nav.showLoading();
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailAddress,
          password: password
      );
       var objuser=await DatabaseUtlis.getUser(credential.user?.uid??'');
if (objuser==null){      nav.hideLoading();
  nav.showMessage('try again');
}else{
  nav.navigateToHome('Login Successful',objuser);
}
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        nav.hideLoading();
        nav.showMessage('No user found for that email');
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        nav.hideLoading();
        nav.showMessage('Wrong password provided for that user');

        print('Wrong password provided for that user.');
      }
    }catch(e){
      nav.hideLoading();
      nav.showMessage(e.toString());
    }
  }
}