import 'package:chatappmvvm/add_room/addromm_screen.dart';
import 'package:chatappmvvm/database/data_base.dart';
import 'package:chatappmvvm/home_screen/home_navigator.dart';
import 'package:chatappmvvm/home_screen/home_view_model.dart';
import 'package:chatappmvvm/reuziables/room_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/room.dart';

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
             ,body: StreamBuilder<QuerySnapshot<RoomModel?>>(stream: DatabaseUtlis.getRooms(),
              builder:(context, asyncSnapShot) {
                if(asyncSnapShot.connectionState==ConnectionState.waiting){
                  return Row(children: [
                    Text('Loading........'),
                    CircularProgressIndicator()
                  ],);
                }
                else if(asyncSnapShot.hasError){
                  return Text(asyncSnapShot.hasError.toString());
                }
                else{
                  List<RoomModel?> roomsList=asyncSnapShot.data?.docs.map((e)=>
                  e.data()).toList()??[];

                  return GridView.builder(
                    padding: EdgeInsets.only(top: 85),
                    itemBuilder: (context, index) {
                      return RoomWidget(room: roomsList[index]!);
                    },
                    gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,mainAxisSpacing: 8)
                    ,itemCount: roomsList.length,);
                }
              },

          ),
          )
        ]


      ),
    );

  }
}
