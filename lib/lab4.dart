import 'package:flutter/material.dart';

void main() {
  runApp(const Lab4App());
}

class Lab4App extends StatefulWidget {
  const Lab4App({super.key});

  @override
  State<Lab4App> createState() => _Lab4AppState();
}

class _Lab4AppState extends State<Lab4App> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepPurple,
      ),

      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

      home: HomePage(
        isDarkMode: isDarkMode,
        onToggleTheme: () {
          setState(() {
            isDarkMode = !isDarkMode;
          });
        },
      ),
    );
  }
}


class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 – Flutter UI Fundamentals'),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
            onPressed: onToggleTheme,
          )
        ],
      ),
      body: ListView(
        children: [
          _buildMenuItem(
            context,
            'Exercise 1 – Core Widgets',
            const Exercise1Page(),
          ),
          _buildMenuItem(
            context,
            'Exercise 2 – Input Widgets',
            const Exercise2Page(),
          ),
          _buildMenuItem(
            context,
            'Exercise 3 – Layout Basics',
            const Exercise3Page(),
          ),
          _buildMenuItem(
            context,
            'Exercise 4 – App Structure',
            const Exercise4Page(),
          ),
          _buildMenuItem(
            context,
            'Exercise 5 – UI Debug & Fix',
            const Exercise5Page(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
      BuildContext context, String title, Widget page) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }
}

//ex1

class Exercise1Page extends StatelessWidget {
  const Exercise1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 1 – Core Widgets')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Flutter Core Widgets',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Icon(Icons.movie, size: 60),
            const SizedBox(height: 12),
            Image.network(
              'https://tse4.mm.bing.net/th/id/OIP.CIXxgBXzeAgwrhwTgQPJswHaEK',
              height: 150,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 12),
            const Card(
              child: ListTile(
                leading: Icon(Icons.star),
                title: Text('Avengers'),
                subtitle: Text('Sci-Fi Movie'),
              ),
            )
          ],
        ),
      ),
    );
  }
}

//ex2

class Exercise2Page extends StatefulWidget {
  const Exercise2Page({super.key});

  @override
  State<Exercise2Page> createState() => _Exercise2PageState();
}

class _Exercise2PageState extends State<Exercise2Page> {
  double sliderValue = 5;
  bool isFavorite = false;
  String selectedType = 'Action';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 2 – Input Widgets')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Slider(
              min: 0,
              max: 10,
              value: sliderValue,
              onChanged: (value) {
                setState(() {
                  sliderValue = value;
                });
              },
            ),
            Text('Rating: ${sliderValue.toStringAsFixed(1)}'),

            SwitchListTile(
              title: const Text('Favorite'),
              value: isFavorite,
              onChanged: (value) {
                setState(() {
                  isFavorite = value;
                });
              },
            ),

            RadioListTile(
              title: const Text('Action'),
              value: 'Action',
              groupValue: selectedType,
              onChanged: (value) {
                setState(() {
                  selectedType = value!;
                });
              },
            ),
            RadioListTile(
              title: const Text('Drama'),
              value: 'Drama',
              groupValue: selectedType,
              onChanged: (value) {
                setState(() {
                  selectedType = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

//ex3

class Exercise3Page extends StatelessWidget {
  const Exercise3Page({super.key});

  @override
  Widget build(BuildContext context) {
    final movies = ['Avengers', 'Batman', 'Spiderman', 'Iron Man'];

    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 3 – Layout Basics')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Popular Movies',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: movies.length,
                itemBuilder: (_, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(movies[index]),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

//ex4

class Exercise4Page extends StatelessWidget {
  const Exercise4Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 4 – App Structure')),
      body: const Center(
        child: Text(
          'Scaffold + AppBar + FAB',
          style: TextStyle(fontSize: 18),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('FAB clicked')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

//ex5

class Exercise5Page extends StatelessWidget {
  const Exercise5Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 5 – Debug UI')),
      body: SingleChildScrollView(
        child: Column(
          children: List.generate(
            20,
                (index) => ListTile(title: Text('Item $index')),
          ),
        ),
      ),
    );
  }
}
