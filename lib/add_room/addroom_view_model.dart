import 'dart:async';

import 'package:chatappmvvm/database/data_base.dart';
import 'package:chatappmvvm/home_screen/home_navigator.dart';
import 'package:chatappmvvm/model/room.dart';
import 'package:flutter/cupertino.dart';

import 'addroom_navigator.dart';

class AddRoomViewModel extends ChangeNotifier{
 late AddRoomNavigator navigator;

  void addRoom(String catagoryId,String description,String roomName,){
  RoomModel room =RoomModel(catagoryId:catagoryId ,description:description,roomName:roomName );
  try {
   Timer(Duration(seconds: 5),() {
      navigator.ShowLoading();
   });
   DatabaseUtlis.addRoom(room);
   navigator.hideLoading();
   navigator.showmessageSuccess('Room added successfully');
  }catch(e){
    navigator.hideLoading();
   navigator.showmessageSuccess(e.toString());
  }
 }
}