
import 'package:flutter/material.dart';

void main() {
  runApp(const HomeCarWashApp());
}

class HomeCarWashApp extends StatelessWidget {
  const HomeCarWashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HOME CAR WASH',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedService = 'Full Car Wash';

  final List<String> services = [
    'Exterior Car Wash',
    'Interior Cleaning',
    'Full Car Wash',
    'Bike Wash',
    'Foam Wash',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'HOME CAR WASH',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const Text(
              'మీ ఇంటి దగ్గరే కార్ వాష్ సర్వీస్',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 25),
            const Text(
              'Select Your Service',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            ...services.map((service) {
              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.local_car_wash,
                    color: Colors.blue,
                    size: 30,
                  ),
                  title: Text(service),
                  trailing: Radio<String>(
                    value: service,
                    groupValue: selectedService,
                    onChanged: (value) {
                      setState(() {
                        selectedService = value!;
                      });
                    },
                  ),
                  onTap: () {
                    setState(() {
                      selectedService = service;
                    });
                  },
                ),
              );
            }),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '$selectedService selected. Booking feature coming soon!',
                      ),
                    ),
                  );
                },
                child: const Text(
                  'BOOK NOW',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Center(
              child: Text(
                'Serving Vizianagaram',
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
