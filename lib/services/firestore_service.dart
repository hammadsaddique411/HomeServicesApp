import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/worker_model.dart';

class FirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  // SAVE WORKER
  Future<void> addWorker(WorkerModel worker) async {
    await firestore.collection("workers").add(worker.toMap());
  }

  // GET WORKERS (FIXED - SAFE MATCH)
  Stream<List<WorkerModel>> getWorkersByCategory(String category) {
    return firestore
        .collection("workers")
        .where("category", isEqualTo: category.toLowerCase().trim())
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return WorkerModel.fromMap(doc.data());
          }).toList();
        });
  }
}
