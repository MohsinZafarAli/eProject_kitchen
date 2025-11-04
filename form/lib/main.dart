import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyForm(),
    );
  }
}

class MyForm extends StatefulWidget {
  const MyForm({super.key});

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();
  String result = "";

  void add() {
    var a = double.tryParse(num1.text) ?? 0;
    var b = double.tryParse(num2.text) ?? 0;
    var sum = a + b;
    setState(() {
      result = "Addition: $sum";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Addition Form"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Container(
            width: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: num1,
                  decoration: InputDecoration(
                    hintText: "Email",
                    labelText: "Email",
                    icon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: num2,
                  decoration: InputDecoration(
                    hintText: "Password",
                    labelText: "Pasword",
                    icon: Icon(Icons.password),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: add,
                  child: Text("Add"),
                ),
                SizedBox(height: 20),
                Text(
                  result
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
