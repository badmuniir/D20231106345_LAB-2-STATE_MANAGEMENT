import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget{
    const MyApp({super.key});
    //writing own wersion build
    @override
    //widget build = create custom widget 
    //BuildContext context = location this widget
  Widget build(BuildContext context){
    //use MaterialApp widget feature
    //Materialapp is main structure in flutter
    return MaterialApp(
        title: 'Color Mixer',
        //home = first page
        home: ColorMixerPage(),
    );
  }
}
//StatefulWidget - widget can change when user interact
class ColorMixerPage extends StatefulWidget{
    const ColorMixerPage({super.key});
    @override
    //function manage in _ColorMixerPageState
    State<ColorMixerPage> createState() => _ColorMixerPageState();
}

class _ColorMixerPageState extends State<ColorMixerPage>{
  double red = 0;
  double green = 0;
  double blue = 0;

  void updateColor(String channel, double value){
    setState(() {
      if (channel == 'red') red = value;
      if (channel == 'green') green = value;
      if (channel == 'blue') blue = value;
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Color Mixer')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        //Column - automatic allign themselve vertically
        child:Column(
          //children = allow many thing use padding
          children: [
            ColorCircle(
              color: Color.fromRGBO(red.toInt(), green.toInt(), blue.toInt(), 1),
              //size circle
              size: 150,
            ),
            SizedBox(height: 30),
            ColorValueChanger(
              label: "Red",
              value: red,
              //current color
              activeColor: Colors.red,
              //change color via user slide
              onChanged: (val) => updateColor('red', val),
            ),
            ColorValueChanger(
              label: "green",
              value: green,
              //current color
              activeColor: Colors.green,
              //change color via user slide
              onChanged: (val) => updateColor('green', val),
            ),
            ColorValueChanger(
              label: "blue",
              value: blue,
              //current color
              activeColor: Colors.blue,
              //change color via user slide
              onChanged: (val) => updateColor('blue', val),
            ),
          ],
        ),
        ),
    );
  }
}
    

