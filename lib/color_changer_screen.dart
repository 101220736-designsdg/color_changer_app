import 'package:flutter/material.dart';
import 'dart:math'; 


class ColorChangerScreen extends StatefulWidget {
  const ColorChangerScreen({super.key});

  @override
  State<ColorChangerScreen> createState() => _ColorChangerScreenState();
}

class _ColorChangerScreenState extends State<ColorChangerScreen> {

  int red = 100;
  int green = 200;
  int blue = 150;

  
  int directionIndex = 0;

  
  final List<Alignment> directions = [
    Alignment.topCenter,     
    Alignment.centerLeft,    
    Alignment.topLeft,       
    Alignment.topRight       
  ];

  
  void changeColor() {
    setState(() {
      red = Random().nextInt(256);     
      green = Random().nextInt(256);
      blue = Random().nextInt(256);
    });
  }

  
  void changeDirection() {
    setState(() {
      directionIndex = (directionIndex + 1) % directions.length;
    });
  }

  
  String getDirectionName() {
    switch (directionIndex) {
      case 0:
        return "Verticc";
      case 1:
        return "Horizontal";
      case 2:
        return "Left toRight";
      case 3:
        return "Rightto Left";
      default:
        return "Unknown";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: directions[directionIndex],
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(red, green, blue, 1),
              Colors.white,
            ],
          ),
        ),
        
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: changeColor,
                child: const Text('Change Color'),
              ),
              const SizedBox(height: 16),
              Text(
                'Red: $red   Green: $green   Blue: $blue',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: changeDirection,
                child: const Text('Change Direction'),
              ),
              const SizedBox(height: 10),
              Text(
                'Direction: ${getDirectionName()}',
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
