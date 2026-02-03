// Copyright (c) 2019, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:flutter/material.dart';
import 'dart:math' show Random;

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Material 3'ü aktif etmek iyi bir pratiktir
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({
    Key? key,
    required this.title,
  }) : super(key: key);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  Map<int, IconData> iconTypeMap = {
    0: Icons.arrow_back,
    1: Icons.arrow_forward,
    2: Icons.subdirectory_arrow_left,
    3: Icons.subdirectory_arrow_right,
    4: Icons.arrow_upward,
    5: Icons.arrow_back,
    6: Icons.arrow_back,
    7: Icons.arrow_back,
    8: Icons.arrow_back,
    9: Icons.arrow_back,
    10: Icons.arrow_back,
    11: Icons.arrow_back,
    12: Icons.arrow_back,
    13: Icons.arrow_back,
  };

  List<IconData> iconTypeList = [
    Icons.arrow_back,
    Icons.arrow_forward,
    Icons.subdirectory_arrow_left,
    Icons.subdirectory_arrow_right,
    Icons.arrow_upward,
    Icons.arrow_back,
    Icons.arrow_back,
    Icons.arrow_back,
    Icons.arrow_back,
    Icons.arrow_back,
    Icons.arrow_back,
    Icons.arrow_back,
    Icons.arrow_back,
    Icons.arrow_back,
  ];

  IconData getTypeIcon(int? type) {
    IconData icon;

    switch (type) {
      case 0: //Left
        icon = Icons.arrow_back;
        break;
      case 1: //Right
        icon = Icons.arrow_forward;
        break;
      case 2: //Sharp left
        icon = Icons.subdirectory_arrow_left;
        break;
      case 3: //Sharp right
        icon = Icons.subdirectory_arrow_right;
        break;
      case 4: //Slight left
        icon = Icons.arrow_back;
        break;
      case 5: //Slight right
        icon = Icons.arrow_back;
        break;
      case 6: //Straight
        icon = Icons.arrow_back;
        break;
      case 7: //Enter roundabout
        icon = Icons.arrow_back;
        break;
      case 8: //Exit roundabout
        icon = Icons.arrow_back;
        break;
      case 9: //U-turn
        icon = Icons.arrow_back;
        break;
      case 10: //Goal
        icon = Icons.arrow_back;
        break;
      case 11: //Depart
        icon = Icons.arrow_back;
        break;
      case 12: //Keep left
        icon = Icons.arrow_back;
        break;
      case 13: //Keep right
        icon = Icons.arrow_back;
        break;
      default:
        icon = Icons.arrow_upward;
    }

    return icon;
  }

  void _incrementCounter() {
    setState(() {
      _counter = Random().nextInt(20);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              // HATA DÜZELTİLDİ: headline4 -> headlineMedium
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20), // Görünüm için biraz boşluk
            const Text('Switch Case'),
            Icon(getTypeIcon(_counter), size: 40),
            
            const SizedBox(height: 10),
            const Text('Map Senaryosu'),
            Icon(iconTypeMap[_counter] ?? Icons.arrow_upward, size: 40),
            
            const SizedBox(height: 10),
            const Text('List Senaryosu'),
            // Mod alma yöntemi liste sınırlarını aşmamak için güvenlidir
            Icon(iconTypeList[_counter % iconTypeList.length], size: 40),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}