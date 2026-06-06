import 'package:flutter/material.dart';

import 'worker_list_screen.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {
      "name": "Plumber",
      "icon": Icons.plumbing,
      "color1": Colors.blue,
      "color2": Colors.lightBlue,
    },

    {
      "name": "Electrician",
      "icon": Icons.electrical_services,
      "color1": Colors.orange,
      "color2": Colors.deepOrange,
    },

    {
      "name": "Car Wash",
      "icon": Icons.local_car_wash,
      "color1": Colors.green,
      "color2": Colors.teal,
    },

    {
      "name": "Gardening",
      "icon": Icons.yard,
      "color1": Colors.teal,
      "color2": Colors.green,
    },

    {
      "name": "Solar Wash",
      "icon": Icons.solar_power,
      "color1": Colors.amber,
      "color2": Colors.orange,
    },

    {
      "name": "Painter",
      "icon": Icons.format_paint,
      "color1": Colors.purple,
      "color2": Colors.deepPurple,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "Home Services",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Select Service",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              "Find trusted workers easily",
              style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: GridView.builder(
                itemCount: categories.length,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1,
                ),

                itemBuilder: (context, index) {
                  final category = categories[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WorkerListScreen(
                            categoryName: category["name"],
                            category: '',
                          ),
                        ),
                      );
                    },

                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [category["color1"], category["color2"]],
                        ),

                        borderRadius: BorderRadius.circular(25),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),

                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Icon(category["icon"], size: 60, color: Colors.white),

                          const SizedBox(height: 15),

                          Text(
                            category["name"],

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
