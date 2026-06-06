import 'package:flutter/material.dart';
import 'package:home_services_app/screens/customer/worker_list_screen.dart'
    show WorkerListScreen;

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Services"), centerTitle: true),

      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(12),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,

        children: [
          _buildCard(context, "Plumber", Icons.plumbing),
          _buildCard(context, "Electrician", Icons.electrical_services),
          _buildCard(context, "Car Wash", Icons.local_car_wash),
          _buildCard(context, "Gardening", Icons.yard),
          _buildCard(context, "Solar Cleaning", Icons.wb_sunny),
          _buildCard(context, "Painter", Icons.format_paint),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, String title, IconData icon) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WorkerListScreen(
              category: title.toLowerCase(),
              categoryName: null,
            ),
          ),
        );
      },

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.blue),

            const SizedBox(height: 10),

            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
