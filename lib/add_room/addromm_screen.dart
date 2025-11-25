
import 'package:chatappmvvm/add_room/addroom_navigator.dart';
import 'package:chatappmvvm/add_room/addroom_view_model.dart';
import 'package:chatappmvvm/model/catagory.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../reuziables/text_form_filed.dart';

class AddRoom extends StatefulWidget {
static String routeName='addRoom';
  @override
  State<AddRoom> createState() => _AddRoomState();
}

class _AddRoomState extends State<AddRoom>implements AddRoomNavigator {
AddRoomViewModel addRoomViewModel=AddRoomViewModel();
var formKey=GlobalKey<FormState>();
TextEditingController nameController=TextEditingController();
TextEditingController desController=TextEditingController();


var catagoryList=Catagoryy.getCatagoryy();
 late Catagoryy selectedItem;
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    addRoomViewModel.navigator=this;
    selectedItem=catagoryList[0];
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:(context) => addRoomViewModel ,
      child: Stack(
        children: [Container(color: Colors.white),
          Image.asset('assets/images/background.png',width:double.infinity,fit: BoxFit.fill,),
          Scaffold(
            backgroundColor:Colors.transparent ,
            appBar: AppBar(
              elevation: 0,
              centerTitle: true,
              title: Text('Add Room'),
               backgroundColor: Colors.transparent,
            ),
           body: Container(
             width: double.infinity,
             padding: EdgeInsets.all(12),
             margin:EdgeInsets.symmetric(horizontal: 18,vertical: 35),
             decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(17),
               color: Colors.white,
               boxShadow: [
                 BoxShadow(
                   color: Colors.black.withOpacity(0.3), // Shadow color and opacity
                   spreadRadius: 5, // Extends the shadow outwards
                   blurRadius: 10, // Blurs the edges of the shadow
                   offset: Offset(0, 5), // Shifts the shadow horizontally and vertically
                 ),
               ],
             ),
             child:  Form(
               key: formKey ,
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.stretch,
                 children: [Text('Creat New Room'),
                 SizedBox(
                   height: 15,
                 ),
                 Image.asset('assets/images/room.png'),
                   TextFormFiled1(controller: nameController,validator: (text){
    if(text==null||text.trim().isEmpty){
    return 'please Enter titel';
    }},hintText: 'Room Name',),

                   SizedBox(
                     height: 15,
                   ),
                   DropdownButton<Catagoryy>(
                       isExpanded: true,value: selectedItem,
                       items: catagoryList.map((catagory)=>
                   DropdownMenuItem<Catagoryy>(value: catagory,child: Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [ Text(catagory.titel??''),
                     Image.asset(catagory.image??'')
                     ],
                   ))
                   ).toList()

                       , onChanged: (newcatagory){
                     if(newcatagory==null)return;
                     selectedItem=newcatagory;
                     setState(() {

                     });
                       }),

                   TextFormFiled1(controller: desController,validator: (text){
                     if(text==null||text.trim().isEmpty){
                       return 'please Enter description';
                     }


                   },hintText: 'description',),
ElevatedButton(onPressed: (){
  createRoom();
}, child: Text('Create Room'))

                 ],
               ),
             ),
           ),

          )
        ]
          )


      );


  }

  void createRoom() {
   if(formKey.currentState?.validate()==true){
     addRoomViewModel.addRoom(selectedItem.idCatagoy??"", desController.text,
         nameController.text,);
   }
  }

  @override
  void ShowLoading() {
    // TODO: implement ShowLoading
    showDialog(context: context, builder: (context)=>
        AlertDialog( content: Row(
          children: [Text('Loading....'),
            SizedBox(width: 10,),
            CircularProgressIndicator()
          ],
        ),)
    );
  }

  @override
  void hideLoading() {
    // TODO: implement hideLoading
    Navigator.pop(context);
  }

  @override
  void showmessageSuccess(String message) {
  showDialog(context: context, builder: (context) {
    return AlertDialog(
      content: Text(message),
    );
  },);
    // TODO: implement showmessageSuccess
  }
}
