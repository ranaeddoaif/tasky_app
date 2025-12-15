import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tasky_app/features/auth/data/models/user_model.dart';

class AuthFirebase {
  static CollectionReference<UserModel> getCollectionUser() {
    return FirebaseFirestore.instance
        .collection('Users')
        .withConverter<UserModel>(
          fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
          toFirestore: (value, _) => value.toJson(),
        );
  }

  static Future<void> addUser({
    required String userName,
    required String email,
    required String password,
  }) async {
    String id = FirebaseAuth.instance.currentUser!.uid;
    await getCollectionUser()
        .doc(id)
        .set(
          UserModel(
            id: id,
            userName: userName,
            password: password,
            email: email,
          ),
        );
  }
}
