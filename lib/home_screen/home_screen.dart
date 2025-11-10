import 'package:chatappmvvm/add_room/addromm_screen.dart';
import 'package:chatappmvvm/database/data_base.dart';
import 'package:chatappmvvm/home_screen/home_navigator.dart';
import 'package:chatappmvvm/home_screen/home_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
static String routeName='homeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>implements HomeNavigator {
HomeViewModel homeViewModel=HomeViewModel();
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    homeViewModel.navigator=this;
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:(context) => homeViewModel ,
      child: Stack(
        children: [Container(color: Colors.white),
          Image.asset('assets/images/background.png',width:double.infinity,fit: BoxFit.fill,),
          Scaffold(
            backgroundColor:Colors.transparent ,
            appBar: AppBar(
              elevation: 0,
              centerTitle: true,
              title: Text('Chat App'),
               backgroundColor: Colors.transparent,
            ),
            floatingActionButton: FloatingActionButton(
             child: Icon(Icons.add), onPressed: (){
               Navigator.of(context).pushNamed(AddRoom.routeName);
            },
          )
          )
        ]


      ),
    );

  }
}
