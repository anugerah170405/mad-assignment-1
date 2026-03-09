import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'First App',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 183, 58, 58),
        ),
      ),
      home: const MyHomePage(title: 'MAD Assignment#1'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
      final messenger = ScaffoldMessenger.of(context);

      messenger.hideCurrentSnackBar(); // hapus snackbar yang sedang tampil

      messenger.showSnackBar(
        const SnackBar(
          content: Text('Reset successfully'),
          duration: Duration(seconds: 2),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          spacing: 20,
          children: [
            Container(
              child: const Text('You have pushed the button this many times:'),
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 255, 205, 205),
                border: Border.fromBorderSide(
                  BorderSide(color: Colors.redAccent),
                ),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            SizedBox(height: 10),
            Text(
              '$_counter',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontSize: 100),
            ),
            SizedBox(height: 10),

            ElevatedButton(onPressed: _reset, child: Text('Reset')),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
