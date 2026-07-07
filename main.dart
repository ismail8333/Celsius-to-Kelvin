import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Celtokelvin-Ismail Shaheen'),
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
  int _counter = 0; String t1='', display= 'Press the button down below when you are ready'; double n1=0.0; Color clr=Colors.yellow;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  String convertToKelvin(){
    display = ' $t1 Celsius is ${ n1 + 273} Kelvin.  ';
    if (t1.isEmpty) {clr = Colors.red; display='Enter a Celsius pls';}
    else if (n1 > 30) {display = display + ' Hot'; clr = Colors.white;}
    else if (n1 <=30 && n1 >0) {display = display + ' Warm.'; clr = Colors.white;}
    else if (n1 <=0 && n1 >-20) {display = display + ' Cold'; clr = Colors.white;}
    else if (n1 <=-20) {display = display + ' Extreme cold'; clr = Colors.white;}

    setState(() {
    });    return display;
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
          children: [
            Container(width: 330, height: 60, color: clr,child: Text(display,
              style:
              TextStyle(fontSize: 20),),),
            TextField( keyboardType: TextInputType.number,decoration:
            InputDecoration(
                border: OutlineInputBorder(),label:Text('Enter Celsius Please')
            ),
              onChanged: (text){
                t1 = text;
                n1= double.parse(t1);
              },
            ),
            RawMaterialButton(onPressed: convertToKelvin,child:
            Container(width: 150,height: 40,
              color: Colors.blue,
              child:  Text('Convert to kelvin'),),
            )
          ],
        ),
      ),

    );
  }
}
