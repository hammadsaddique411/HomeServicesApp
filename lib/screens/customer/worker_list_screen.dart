import 'package:flutter/material.dart';

import '../../models/worker_model.dart';
import '../../services/firestore_service.dart';
import 'worker_detail_screen.dart';

class WorkerListScreen extends StatelessWidget {
  final String category;

  WorkerListScreen({super.key, required this.category, required categoryName});

  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.toUpperCase()), centerTitle: true),

      body: StreamBuilder<List<WorkerModel>>(
        stream: firestoreService.getWorkersByCategory(category),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final workers = snapshot.data!;

          if (workers.isEmpty) {
            return const Center(child: Text("No workers found"));
          }

          return ListView.builder(
            itemCount: workers.length,

            itemBuilder: (context, index) {
              final worker = workers[index];

              return ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WorkerDetailScreen(worker: worker),
                    ),
                  );
                },

                leading: const Icon(Icons.person),
                title: Text(worker.name),
                subtitle: Text(worker.phone),
                trailing: const Icon(Icons.arrow_forward),
              );
            },
          );
        },
      ),
    );
  }
}
