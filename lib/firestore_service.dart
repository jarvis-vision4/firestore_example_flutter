
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final db = FirebaseFirestore.instance;
  void add(Map<String, dynamic> user){
    db.collection("users").add(user).then((DocumentReference doc){
      log("Success");
      log('DocumentSnapshot added with ID: ${doc.id}');
    });
  }
  void getAll()async{
    List<User> users=[];
    await db.collection("users").get().then((event) {
      for (var doc in event.docs) {
        users.add(User.fromJson(doc.data()));
        for(var user in users){
          log(user.first + user.last);
        }
        log("${doc.id} => ${doc.data()}");
      }
    });
  }
  void deleteUser()async{
    await db.collection("users").doc("0afF5jt1KJBoIeHrouDi").delete();
    log("Delete Success");
  }
  void searchbyname(String param)async{
   await db.collection("users")
        .where("first", isEqualTo: param)
        .get().then((event){
          for(var doc in event.docs){
            log("${doc.id} => ${doc.data()}");
          }
   });
  }
  void updateField(int born)async{
   await db.collection("users")
        .doc("8hblMgWT6Z47nledP1so")
        .update({
      "born": born
    });
  }
}
class User {
  final String first;
  final String last;
  final int born;
  User(this.first,this.last,this.born);
  factory User.fromJson(Map<String,dynamic> json)=>User(
    json["first"],
    json["last"],
    json["born"]
  );
}