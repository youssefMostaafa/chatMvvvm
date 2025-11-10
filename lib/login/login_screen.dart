import 'package:chatappmvvm/database/model_user.dart';
import 'package:chatappmvvm/home_screen/home_screen.dart';
import 'package:chatappmvvm/login/login_view_model.dart';
import 'package:chatappmvvm/provider/user_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../register/register_screen.dart';
import '../reuziables/text_form_filed.dart';
import 'login_navgator.dart';

class LoginScreen extends StatefulWidget {
  static String routeName='loginScreen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>implements NavigatorLogin {
  var formKey=GlobalKey<FormState>();

  TextEditingController emailController=TextEditingController();
LoginViewModel model=LoginViewModel();
  TextEditingController passwordController=TextEditingController();
@override
  void initState() {

    // TODO: implement initState
    super.initState();
    model.nav=this;
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context)=>model,
      child: Stack(children: [
      Image.asset('assets/images/registerScreen.jpg',fit:BoxFit.fill,height: double.infinity,),
      Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
      title: Text('Login'),
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      ),
      body:Form(
      key:formKey ,
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      TextFormFiled1(controller: emailController,validator: (text){
      if(text==null||text.trim().isEmpty){
      return 'Please enter your email';
      }
      final bool emailValid =
      RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
          .hasMatch(emailController.text);
      if(!emailValid){
      return 'Please enter a valid email';
      }return null;
      },hintText: 'Email',),

      SizedBox(height: 10,),
      TextFormFiled1(controller: passwordController,validator:(text){
      if(text==null||text.trim().isEmpty){
      return 'Please enter your password';
      }if(text.length<6){
      return 'Password must be at least 6 characters long';
      }
      return null;},
      hintText: 'password'),
      SizedBox(height: 10,),

      ElevatedButton(onPressed: (){registerClick();}, child: Text('Login')),
        TextButton(onPressed: (){
          Navigator.of(context).pushNamed(RegisterScreen.routeName);}
         ,child: Text("Don't have account"), )

      ],
      ),
      ),
      )
      ],
      ),
    );
  }

  void registerClick() {
    if(formKey.currentState?.validate()==true){
      model.clickLogin(emailController.text, passwordController.text);
    }
  }

  @override
  void hideLoading() {
    // TODO: implement hideLoading
    Navigator.pop(context);
  }

  @override
  void navigateToHome( String message,MyUser user) {
    // TODO: implement navigateToHome
    var provider =Provider.of<UserProvider>(context,listen: false);
    provider.user=user;
    showDialog(context: context, builder: (context)=>
        AlertDialog(
          content: Text(message),
          actions: [TextButton(onPressed: (){Navigator.of(context).pushNamed(HomeScreen.routeName);},
              child:Text('Ok') )],
        )
    );
  }

  @override
  void showLoading() {
    // TODO: implement showLoading
    showDialog(context: context, builder: (context)=>
        AlertDialog( content: Row(
          children: [Text('Loading....'),
            CircularProgressIndicator()
          ],
        )));
  }

  @override
  void showMessage(String message) {
    // TODO: implement showMessage
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
