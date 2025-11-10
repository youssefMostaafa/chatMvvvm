import 'package:chatappmvvm/database/model_user.dart';
import 'package:chatappmvvm/model/room.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseUtlis{
   static CollectionReference<MyUser> getCollection(){
     return FirebaseFirestore.instance.collection(MyUser.collectionName).withConverter<MyUser>
      (fromFirestore: (snapshot, options) => MyUser.fromJson(snapshot.data()!),
        toFirestore: (value, _) => value.toJson(),);}

 static Future<void> addUser(MyUser user)async{
      var collection= getCollection();
      var docref=collection.doc();
     return docref.set(user);
    }
    static Future<MyUser?> getUser(String user)async{
     var ref= await getCollection().doc(user).get();
     ref.data();
    }


    static CollectionReference<RoomModel?> getRoomCollection(){
     return FirebaseFirestore.instance.collection(RoomModel.collectionName).withConverter<RoomModel?>
       (fromFirestore: (snapshot, options) => RoomModel.fromjson(snapshot.data()!)
         , toFirestore: (room,_)=>room!.toMap());
    }

    static Future<void> addRoom(RoomModel room){
     var docref=getRoomCollection().doc();
     room.roomId=docref.id;
    return  docref.set(room);
    }
  }
