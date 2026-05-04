import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_concept/provider/count_provider.dart';

class CountExample extends StatefulWidget {
  const CountExample({super.key});

  @override
  State<CountExample> createState() => _CountExampleState();
}

class _CountExampleState extends State<CountExample> {

  @override

  void initState() {
    super.initState();
    print("initState called");
    Timer.periodic(Duration(seconds: 1), (timer){
      final countProvider = Provider.of<CountProvider>(context,listen: false);
      countProvider.increment();
    });
  }

  Widget build(BuildContext context) {
    final countProvider = Provider.of<CountProvider>(context, listen: false);
    print("i am building");
    return Scaffold(

      appBar: AppBar(title: const Text('Count Example'),
      backgroundColor: Colors.green,
      ),

      floatingActionButton: FloatingActionButton(onPressed: (){
        countProvider.increment();
      },
      child: Icon(Icons.add)),

      body: Center(
        child:
        Consumer<CountProvider>(builder: (context, value, child){
          return Text(
            value.count.toString(),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 38),
          );
        }),
      ),

    );
  }
}
