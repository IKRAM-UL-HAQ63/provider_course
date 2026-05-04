import 'package:flutter/material.dart';

class ValueNotifyListnerScreen extends StatelessWidget {
  ValueNotifyListnerScreen({super.key});

  ValueNotifier<int> _counter = ValueNotifier(0);
  ValueNotifier<bool> _isVisible = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Value Notify Listner',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueGrey[600],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ValueListenableBuilder(
                valueListenable: _isVisible,
                builder: (context, value, child) {
                  return TextFormField(
                    obscureText: _isVisible.value,
                    decoration: InputDecoration(
                      hintText: "Password",
                      suffix: InkWell(
                        onTap: () {
                          _isVisible.value = !_isVisible.value;
                        },
                        child: Icon(
                          _isVisible.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility,
                        ),
                      ),
                    ),
                  );
                },
              ),
              Center(
                child: ValueListenableBuilder(
                  valueListenable: _counter,
                  builder: (context, value, child) {
                    return Text(
                      _counter.value.toString(),
                      style: TextStyle(fontSize: 50),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _counter.value++;
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
