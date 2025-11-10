class RoomModel {
  static String collectionName = 'rooms';
  String?roomId;
  String?roomName;
  String?catagoryId;
  String? description;

  RoomModel({
    this.roomId,
    this.roomName,
    this.catagoryId,
    this.description,
  });

  RoomModel.fromjson(Map<String, dynamic>json) :this(
    catagoryId: json['catagoryId'],
    description: json['description'],
    roomId: json['roomId'],
    roomName: json['roomName'],
  );


  Map<String, dynamic> toMap() {
    return {
      'roomId': roomId,
      'roomName': roomName,
      'catagoryId': catagoryId,
      'description': description,
    };
  }
}