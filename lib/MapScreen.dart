import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'خريطة Google في Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const FakeMapScreen(),
    );
  }
}

class FakeMapScreen extends StatelessWidget {
  const FakeMapScreen({super.key});

  void _showActionMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('خريطة الحديدة - اليمن'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // 1. صورة الخريطة كخلفية
          Container(
            decoration: const BoxDecoration(
              color: Colors.grey,
              image: DecorationImage(
                image: AssetImage('assets/images/map_background.jpg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.black26, BlendMode.darken),
              ),
            ),
          ),

          const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  child: Text(
                    'مدينة الحديدة',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 4),
              Icon(
                Icons.location_pin,
                color: Colors.red,
                size: 50,
                shadows: [Shadow(color: Colors.black54, blurRadius: 10)],
              ),
            ],
          ),

          Positioned(
            left: 16,
            bottom: 16,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: 'zoom_in_button',
                  onPressed: () => _showActionMessage(context, 'تكبير'),
                  tooltip: 'تكبير',
                  child: const Icon(Icons.add),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: 'zoom_out_button',
                  onPressed: () => _showActionMessage(context, 'تصغير'),
                  tooltip: 'تصغير',
                  child: const Icon(Icons.remove),
                ),
              ],
            ),
          ),

          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton(
              heroTag: 'my_location_button',
              onPressed: () => _showActionMessage(context, 'تحديد موقعي'),
              tooltip: 'موقعي',
              backgroundColor: Colors.white,
              child: Icon(Icons.my_location, color: Colors.blue[800]),
            ),
          ),
        ],
      ),
    );
  }
}
