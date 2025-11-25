import 'package:cloud_firestore/cloud_firestore.dart';

class RoomModel {
  static String collectionName = 'rooms';
  String roomId;
  String roomName;
  String catagoryId;
  String  description;
//  Timestamp createdAt;
  //String image;

  RoomModel({
  //  required this.createdAt,
     this.roomId ='',
     required this.roomName,
    required this.catagoryId,
    required this.description,
    //required this.image
  });

  RoomModel.fromjson(Map<String, dynamic>json) :this(
    catagoryId: json['catagoryId'],
    description: json['description'],
    roomId: json['roomId'],
    roomName: json['roomName']
    //  createdAt:json['catagoryId']as Timestamp,
    //image:  json['image']
  );


  Map<String, dynamic> toMap() {
    return {
      'roomId': roomId,
      'roomName': roomName,
      'catagoryId': catagoryId,
      'description': description,
      //'createdAt':createdAt
      //'image':image
    };
  }
}