import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  // DÜZELTME BURADA:
  // 1. 'Key' parametresi 'Key?' (nullable) yapıldı.
  // 2. 'title' parametresi zorunlu olduğu için başına 'required' eklendi.
  MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$_counter"),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _incrementCounter,
          ),
        ],
      ),
      body: Center(
        child: ListView(
          children: [
            // if kontrolü liste içinde bu şekilde kullanılabilir (Collection if)
            if (_counter > 10)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: [
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                  Icon(Icons.search),
                ]),
              ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Ben bir başlık göstericisi"),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: Icon(Icons.add), // FloatingActionButton iconu eksikti, eklendi.
      ),
      drawer: Drawer(),
      endDrawer: Drawer(),
      bottomNavigationBar: Container(height: 70, color: Colors.tealAccent),
    );
  }
}