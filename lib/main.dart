import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateful Widget',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  int _incrementValue = 1;
  static const int _maxLimit = 100;

  List<int> _history = [];

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Congratulations! 🎉"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) {
        _counter--;
        _history.add(_counter);
      }
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
      _history.add(_counter);
    });
  }

  void _incrementCounter() {
    setState(() {
      if (_counter + _incrementValue >= _maxLimit) {
        _counter = _maxLimit;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Maximum limit reached!"),
          ),
        );

        _showSuccessDialog("You reached 100! 🎉");
      } else {
        _counter += _incrementValue;

        if (_counter == 50) {
          _showSuccessDialog("You reached 50! Great job!");
        }
      }

      _history.add(_counter);
    });
  }

  void _undoCounter() {
    setState(() {
      if (_history.isNotEmpty) {
        _history.removeLast();
        _counter = _history.isNotEmpty ? _history.last : 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateful Widget'),
      ),
      body: Column(
        children: [

          // 🔹 EXACT STARTER STRUCTURE
          Center(
            child: Container(
              color: _counter == 0
                  ? Colors.red
                  : _counter > 50
                      ? Colors.green
                      : Colors.blue,
              padding: const EdgeInsets.all(20),
              child: Text(
                '$_counter',
                style: const TextStyle(
                  fontSize: 50.0,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          Slider(
            min: 0,
            max: _maxLimit.toDouble(),
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),

          const SizedBox(height: 10),

          const Text(
            "Set Custom Value:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Enter increment value",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                int? newValue = int.tryParse(value);
                if (newValue != null) {
                  _incrementValue = newValue;
                }
              },
            ),
          ),

          ElevatedButton(
            onPressed: _decrementCounter,
            child: const Text("Decrement"),
          ),

          const SizedBox(height: 8),

          ElevatedButton(
            onPressed: _resetCounter,
            child: const Text("Reset"),
          ),

          const SizedBox(height: 8),

          ElevatedButton(
            onPressed: _incrementCounter,
            child: const Text("Increment"),
          ),

          const SizedBox(height: 8),

          ElevatedButton(
            onPressed: _undoCounter,
            child: const Text("Undo"),
          ),

          const SizedBox(height: 10),

          const Text(
            "Counter History:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _history.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text("Value: ${_history[index]}"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}