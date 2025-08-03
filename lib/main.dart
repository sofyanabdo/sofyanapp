import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Main App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainAppScreen(), // Set MainAppScreen as the home page
    );
  }
}

class MainAppScreen extends StatelessWidget {
  const MainAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('مرحبن بكم في جمهورية السودان')),
      body: Center(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: <Widget>[
            _buildAppOption(context, 'وزارة الخارجيه', 'Home.dart'),
            _buildAppOption(context, 'وزارة الداخليه', 'ecommerce_route'),
            _buildAppOption(context, 'وزارة العدل', 'notes_route'),
            _buildAppOption(context, 'وزارة الماليه', 'weather_route'),
            // Add more options as needed
          ],
        ),
      ),
    );
  }

  Widget _buildAppOption(BuildContext context, String title, String routeName) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          // Navigate to the specific application page
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PlaceholderAppScreen(appName: title),
            ),
          );
          // In a real app, you would use named routes or a more complex routing solution:
          // Navigator.pushNamed(context, routeName);
        },
      ),
    );
  }
}

// A placeholder screen for demonstration
class PlaceholderAppScreen extends StatelessWidget {
  final String appName;

  const PlaceholderAppScreen({super.key, required this.appName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(appName)),
      body: Center(
        child: Text(
          'This is the $appName section!',
          style: const TextStyle(fontSize: 24.0),
        ),
      ),
    );
  }
}
