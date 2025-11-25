import 'package:chatappmvvm/model/model_user.dart';
import 'package:chatappmvvm/model/message.dart';
import 'package:chatappmvvm/model/room.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseUtlis {
  static CollectionReference<MyUser> getCollection() {
    return FirebaseFirestore.instance.collection(MyUser.collectionName)
        .withConverter<MyUser>
      (fromFirestore: (snapshot, options) => MyUser.fromJson(snapshot.data()!),
      toFirestore: (value, _) => value.toJson(),);
  }

  static Future<void> addUser(MyUser user) async {
    return getCollection().doc(user.id).set(user);
  }

  static Future<MyUser?> getUser(String user) async {
    var ref = await getCollection().doc(user).get();
    return ref.data();
  }


  static CollectionReference<RoomModel?> getRoomCollection() {
    return FirebaseFirestore.instance.collection(RoomModel.collectionName)
        .withConverter<RoomModel?>
      (fromFirestore: (snapshot, options) =>
        RoomModel.fromjson(snapshot.data()!)
        , toFirestore: (room, _) => room!.toMap());
  }

  static Future<void> addRoom(RoomModel room) {
    var docref = getRoomCollection().doc();
    room.roomId = docref.id;
    return docref.set(room);
  }

  static Stream<QuerySnapshot<RoomModel?>> getRooms() {
    return getRoomCollection().orderBy('roomId', descending: true).snapshots();
  }

  static CollectionReference<Message> getMessageCollection(String roomId) {
    return FirebaseFirestore.instance.collection(RoomModel.collectionName).doc(
        roomId).
    collection(Message.collectionName).withConverter<Message>(
        fromFirestore: (snapshot, options) => Message.fromjson(snapshot.data()!)
        , toFirestore: (value, options) => value.toMap());
  }

  static Future<void> InsirtMessage(Message message) async {
    var docref = getMessageCollection(message.roomId).doc();
    message.id = docref.id;
    return docref.set(message);
  }

  static Stream<QuerySnapshot<Message>>getMessages(String roomId) {
    return getMessageCollection(roomId)
        .orderBy('date')
        .snapshots();
  }
}