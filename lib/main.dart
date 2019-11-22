import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blue, splashColor: Colors.yellow),
      home: MyHomePage(titleText: 'Flutter Demo Homeddd Page'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  MyHomePage({this.titleText});

  final String titleText;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titleText),
      ),
      body: Container(
        color: Colors.yellow,
        child: ListView(
          children: <Widget>[
            // TODO why it doesn't work ?
            InkWell(
              onTap: ()=>{},
              splashColor: Colors.red,
              child: Card(
                elevation: 16,
                child: (ListTile(
                  leading: FlutterLogo(size: 56.0),
                  title: Text("Android is better than iOS"),
                  subtitle: Text('iOS must die'),
                  trailing: Icon(Icons.delete),
                )),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Icon(Icons.error),
                    title: Text("Android is better than iOS"),
                    subtitle: Text('iOS must die'),
                    trailing: Icon(Icons.remove),
                    dense: true,
                  ),
                ),
              ),
            ),
            Container(
              child: SizedBox(
                child: Row(
                  children: <Widget>[
                    Flexible(
                      flex: 1,
                        child: FlutterLogo(
                      size: 100,
                    )),
                    Flexible(
                      flex: 2,
                        child: FlutterLogo(
                      size: 100,
                    )),
                    Flexible(
                      flex: 3,
                        child: Container(
                          decoration: BoxDecoration(
                           borderRadius: BorderRadius.all(Radius.circular(8)),
                            gradient: LinearGradient(
                              colors: [
                                Colors.red,
                                Colors.cyan,
                                Colors.grey,
                                Colors.yellow,
                              ],
                            ),
                          ),
                          child: FlutterLogo(
                      size: 100,
                    ),
                        )),
                    Flexible(
                      flex: 2,
                        child: FlutterLogo(
                      size: 100,
                    )),
                    Flexible(
                      flex: 1,
                        child: FlutterLogo(
                      size: 100,
                    )),
                  ],
                ),
              ),
            )
          ],
        ),
//
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
        splashColor: Colors.red,
        onPressed: () {},
      ),
    );
  }
}
