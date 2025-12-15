import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tasky_app/features/auth/data/models/task_model.dart';
import 'package:tasky_app/features/auth/data/models/user_model.dart';

abstract class TaskFirebase {
  static getCollectionTask() {
    String id = FirebaseAuth.instance.currentUser?.uid ?? "";
    return FirebaseFirestore.instance
        .collection('Users')
        .withConverter<UserModel>(
      fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
      toFirestore: (value, _) => value.toJson(),
    )
        .doc(id)
        .collection("Tasks")
        .withConverter<TaskModel>(
      fromFirestore: (snapshot, _) => TaskModel.fromJson(snapshot.data()!),
      toFirestore: (task, _) => task.toJson(),
    );
  }

  static Future<void> addTask(TaskModel task) async {
    var collection = getCollectionTask().doc();
    var id = collection.id;
    task.id = id;
    await collection.set(task);
  }

  static Future<List<TaskModel>> getAllTasks() async {
    var tasks = await getCollectionTask()
        .orderBy('date', descending: false)
        .get();

    List<QueryDocumentSnapshot<TaskModel>> docs = tasks.docs;
    return docs.map((task) => task.data()).toList();
  }


  static Future<void> deleteTask(String taskId) async {
    await getCollectionTask().doc(taskId).delete();
  }

  static Future<void> updateTaskStatus(String taskId, bool isDone) async {
    await getCollectionTask().doc(taskId).update({
      'isDone': isDone,
    });
  }
}
