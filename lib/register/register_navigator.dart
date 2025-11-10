 import 'package:chatappmvvm/database/model_user.dart';

abstract class RegisterNavigator {
  void showLoading();
  void hideLoading();
  void showMessage(String message,MyUser user);
  void showMessageE(String message);
}