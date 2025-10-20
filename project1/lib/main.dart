import 'package:flutter/material.dart';

void main() {
  runApp(MyInteractiveApp());
}

class MyInteractiveApp extends StatefulWidget {
  @override
  _MyInteractiveAppState createState() => _MyInteractiveAppState();
}

class _MyInteractiveAppState extends State<MyInteractiveApp> {
  String message = 'نص';
  int counter = 0;
  int num1 = 0, num2 = 0, num3 = 0;

  void updateMessage(String type) {
    setState(() {
      if (type == 'سبحان الله') {
        num1++;
        counter = num1;
        message = 'سبحان الله';
      } else if (type == 'الحمد لله') {
        num2++;
        counter = num2;
        message = 'الحمد لله';
      } else if (type == 'الله اكبر') {
        num3++;
        counter = num3;
        message = 'الله اكبر';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              "السبحة الالكترونية",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w100,
              ),
            ),
          ),
          backgroundColor: Colors.cyan,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Text(
              message,
              style: TextStyle(fontSize: 24),
            ),
            Text(
              "$counter",
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // سبحان الله
                Column(
                  children: [
                    Text("سبحان الله"),
                    MaterialButton(
                      onPressed: () {
                        updateMessage('سبحان الله');
                      },
                      color: Colors.cyan,
                      child: Text(
                        "سبحان الله",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),

                // الحمد لله
                Column(
                  children: [
                    Text("الحمد لله"),
                    MaterialButton(
                      onPressed: () {
                        updateMessage('الحمد لله');
                      },
                      color: Colors.cyan,
                      child: Text(
                        "الحمد لله",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),

                // الله اكبر
                Column(
                  children: [
                    Text("الله اكبر"),
                    MaterialButton(
                      onPressed: () {
                        updateMessage('الله اكبر');
                      },
                      color: Colors.cyan,
                      child: Text(
                        "الله اكبر",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
