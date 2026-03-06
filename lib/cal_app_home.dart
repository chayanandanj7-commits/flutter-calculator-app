import 'package:flutter/material.dart';

class Cal_app_home extends StatefulWidget {
  const Cal_app_home({super.key});

  @override
  State<Cal_app_home> createState() => _Cal_app_homeState();
}

class _Cal_app_homeState extends State<Cal_app_home> {
  TextEditingController num1text = TextEditingController();
  TextEditingController num2text = TextEditingController();
  double num1 = 0;
  double num2 = 0;
  double result = 0;
  String op = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator"),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50),
              Text("Enter first number :"),
              SizedBox(height: 20),

              Row(
                children: [
                  Container(
                    width: 300,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      controller: num1text,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),

                  Container(
                    width: 70,
                    child: FloatingActionButton(
                      onPressed: () {
                        num1text.clear();
                      },
                      child: Text("Clear"),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),
              Text("Enter Second  number :"),
              SizedBox(height: 20),

              Row(
                children: [
                  Container(
                    width: 300,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      controller: num2text,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),

                  Container(
                    width: 70,
                    child: FloatingActionButton(
                      onPressed: () {
                        num2text.clear();
                      },
                      child: Text("Clear"),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 20),
                  FloatingActionButton(
                    onPressed: () {
                      op = "+";
                    },
                    child: Text("+"),
                  ),
                  SizedBox(width: 20),
                  FloatingActionButton(
                    onPressed: () {
                      op = "-";
                    },
                    child: Text("-"),
                  ),
                  SizedBox(width: 20),
                  FloatingActionButton(
                    onPressed: () {
                      op = "*";
                    },
                    child: Text("x"),
                  ),
                  SizedBox(width: 20),
                  FloatingActionButton(
                    onPressed: () {
                      op = "/";
                    },
                    child: Text("/"),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 100,
                    width: 200,

                    child: FloatingActionButton(
                      splashColor: Colors.blue,

                      onPressed: () {
                        num1 = double.parse(num1text.text);
                        num2 = double.parse(num2text.text);
                        if (op == '+') {
                          setState(() {
                            result = num1 + num2;
                          });
                        } else if (op == "-") {
                          setState(() {
                            result = num1 - num2;
                          });
                        } else if (op == "*") {
                          setState(() {
                            result = num1 * num2;
                          });
                        } else if (op == "/") {
                          if (num2 == 0) {
                            setState(() {
                              result = 0;
                            });
                          } else {
                            setState(() {
                              result = num1 / num2;
                            });
                          }
                        }
                      },
                      child: Text("See Result"),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(child: Text("$result")),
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
