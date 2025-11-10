import 'package:chatappmvvm/database/model_user.dart';

abstract class NavigatorLogin {
  void showLoading();

  void hideLoading();

  void showMessage(String message);

  void navigateToHome(String message,MyUser user);
}