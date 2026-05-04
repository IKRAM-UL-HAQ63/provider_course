import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/light_provider.dart';


class OnoffSwitch extends StatelessWidget {
  const OnoffSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Light Example"),
      backgroundColor: Colors.blueAccent,),

      body: Center(
        child: Consumer<LightProvider>(
          builder: (context, value, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.lightbulb,
                  size: 100,
                  color: value.isOn ? Colors.yellow : Colors.grey,
                ),

                SizedBox(height: 20),

                Text(
                  value.isOn ? "Light ON" : "Light OFF",
                  style: TextStyle(fontSize: 20),
                ),
              ],
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Provider.of<LightProvider>(context, listen: false).toggle();
        },
        child: Icon(Icons.power_settings_new),
      ),
    );
  }
}