import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class MyHome extends StatefulWidget {
  const MyHome({super.key});
  @override
  State<MyHome> createState() => _MyHomeState();
}
class _MyHomeState extends State<MyHome> {
int a=0;
int b=0;
num c=0;
final displayOneController= TextEditingController();
final displayTwoController= TextEditingController();
  @override
  void initState(){
    super.initState();
      displayOneController.text = a.toString();
      displayTwoController.text = b.toString();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: Center(
      child:Text("Calculator"),),
      backgroundColor: Colors.brown,
      foregroundColor: Colors.white,
      ),
      body:Padding(padding: EdgeInsets.all(20),
      child: Column(
        children: [
          DisplayOne(controller: displayOneController),
              SizedBox(height: 20),
              DisplayTwo(controller:displayTwoController),
              SizedBox(height: 20),
              Text("Result",style: TextStyle(fontWeight: FontWeight.bold,
              fontSize: 20
              ),),
               Text(c.toString(),style: TextStyle(fontWeight: FontWeight.bold,
              fontSize: 30
              ),),
               Spacer(),
               Row( 
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FloatingActionButton(onPressed:(){
                    setState(() {
                      c = num.tryParse(displayOneController.text)! + num.tryParse(displayTwoController.text)!;
                    });
                  },
                  child: Icon(Icons.add),
                  ),
                  FloatingActionButton(onPressed:(){
                    setState(() {
                      c=num.tryParse(displayOneController.text)!-num.tryParse(displayTwoController.text)!;
                    });
                  },
                  child: Icon(CupertinoIcons.minus),
                  ),
                  FloatingActionButton(onPressed:(){
                    setState(() {
                      c=num.tryParse(displayOneController.text)!*num.tryParse(displayTwoController.text)!;
                    });
                  },
                  child: Icon(CupertinoIcons.multiply),
                  ),
                  FloatingActionButton(onPressed:(){
                    setState(() {
                       c=num.tryParse(displayOneController.text)!/num.tryParse(displayTwoController.text)!;
                    });
                  },
                  child: Icon(CupertinoIcons.divide),
                  ),
                ],
               ),
               SizedBox(height: 10),
               FloatingActionButton.extended(onPressed:(){
                  setState(() {
                    a=0;
                    b=0;
                    c=0;
                    displayOneController.clear();
                    displayTwoController.clear();
                  });
                  },
              label: Text("Clear"),
                  ),
               SizedBox(height: 40,)
            ],
          ),
          
      )
    );
  }
}

class DisplayTwo extends StatelessWidget {
  final TextEditingController controller;
  const DisplayTwo({
    super.key, 
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
    decoration: InputDecoration(
      hintText: 'Enter Your Second Number',
      focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 2,
      color: Colors.black,
      ),
      borderRadius: BorderRadius.circular(21)
      ),
    ),
    keyboardType: TextInputType.numberWithOptions(),
                );
  }
}

class DisplayOne extends StatelessWidget {
final TextEditingController controller;
  const DisplayOne({
    super.key,
    required this.controller, 
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
        decoration: InputDecoration(
          hintText: 'Enter Your First Number',
          focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 2,
          color: Colors.black,
          ),
          borderRadius: BorderRadius.circular(21)
          ),
        ),
        keyboardType: TextInputType.numberWithOptions(),
      );
  }
}