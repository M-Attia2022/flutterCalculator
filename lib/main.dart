import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  final _text1 = TextEditingController();
  final _text2 = TextEditingController();
  final _textResult = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('calculator', style: TextStyle(color: Colors.red)),
          centerTitle: true,
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: _text1,
                        decoration: InputDecoration(
                          labelText: ' number 1',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: _text2,
                        decoration: InputDecoration(
                          labelText: ' number 1',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8, right: 8),
                child: TextField(
                  readOnly: true,
                  controller: _textResult,
                  decoration: InputDecoration(
                    labelText: 'resul',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  FilledButton(
                    onPressed: () {
                      double n1, n2, r;
                      n1 = double.parse(_text1.text);
                      n2 = double.parse(_text2.text);
                      r = n1 + n2;
                      _textResult.text = r.toString();
                    },
                    child: Text('+'),
                  ),
                  FilledButton(
                    onPressed: () {
                      double n1, n2, r;
                      n1 = double.parse(_text1.text);
                      n2 = double.parse(_text2.text);
                      r = n1 - n2;
                      _textResult.text = r.toString();
                    },
                    child: Text('-'),
                  ),
                  FilledButton(
                    onPressed: () {
                      double n1, n2, r;
                      n1 = double.parse(_text1.text);
                      n2 = double.parse(_text2.text);
                      r = n1 * n2;
                      _textResult.text = r.toString();
                    },
                    child: Text('*'),
                  ),
                  FilledButton(
                    onPressed: () {
                      double n1, n2, r;
                      n1 = double.parse(_text1.text);
                      n2 = double.parse(_text2.text);
                      r = n1 / n2;
                      _textResult.text = r.toString();
                    },
                    child: Text('/'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
