import 'package:chatappmvvm/database/model_user.dart';
import 'package:chatappmvvm/home_screen/home_screen.dart';
import 'package:chatappmvvm/provider/user_provider.dart';
import 'package:chatappmvvm/register/register_navigator.dart';
import 'package:chatappmvvm/register/register_view_model.dart';
import 'package:chatappmvvm/reuziables/text_form_filed.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class RegisterScreen extends StatefulWidget {
  static String routeName = '';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();


}

class _RegisterScreenState extends State<RegisterScreen>implements RegisterNavigator {
 var formKey=GlobalKey<FormState>();

 TextEditingController emailController=TextEditingController();
 TextEditingController passwordController=TextEditingController();
 TextEditingController repasswordController=TextEditingController();
TextEditingController nameController=TextEditingController();
RegisterViewModel register=RegisterViewModel();
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    register.navigator=this;
  }
 @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context)=>register,
      child: Stack(children: [
        Image.asset('assets/images/registerScreen.jpg',fit:BoxFit.fill,height: double.infinity,),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: Text('Chat App'),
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
              TextFormFiled1(controller: nameController,validator:(text){
                if(text==null||text.trim().isEmpty){
                  return 'Please enter your name';
                }return null;
              } ,hintText: 'Name'),
              SizedBox(height: 10,),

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

              TextFormFiled1(controller: repasswordController,hintText: 'repassword',validator: (text){
      if(text==null||text.trim().isEmpty){
                  return 'Please re-enter your password';
              }if(passwordController.text !=repasswordController.text){
                return 'Password does not match';
              }
      return null;
      },),
      ElevatedButton(onPressed: (){registerClick();}, child: Text('Register'))

            ],),),)],),);}
  void registerClick() async{
   if(formKey.currentState!.validate()==true){
     register.register( emailController.text, passwordController.text, nameController.text);
   }
  }

  @override
  void hideLoading() {
Navigator.pop(context) ; }

  @override
  void showLoading() {
    showDialog(context: context, builder: (context)=>
   AlertDialog( content: Row(
     children: [Text('Loading....'),
     CircularProgressIndicator()
     ],
   )));
  }

  @override
  void showMessage(String message,MyUser user) {
    var userprovider =Provider.of<UserProvider>(context,listen: false);
    userprovider.user=user;
    showDialog(context: context, builder: (context)=>
    AlertDialog(
      content: Text(message),
      actions: [TextButton(onPressed: (){Navigator.of(context).pushNamed(HomeScreen.routeName);}, child:Text('Ok') )],
    )
);
  }

  @override
  void showMessageE(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }


  }

