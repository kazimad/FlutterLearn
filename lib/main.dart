import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:module_2_home_task/utils.dart';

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
  String dataFromPrevScreen;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => showOkDialog(context,dataFromPrevScreen),
      child: Scaffold(
        appBar: AppBar(
          title: Text(titleText),
        ),
        body: Container(
          color: Colors.yellow,
          child: Center(
            child: Text(
              dataFromPrevScreen ?? "Press button below ",
              style: TextStyle(color: Colors.white),
            ),
          ),
//
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          backgroundColor: Colors.blue,
          splashColor: Colors.red,
          onPressed: () async {
            // TODO why it doesn't work
//          dataFromPrevScreen = await Navigator.of(context).push(SlideRightRoute(page: SecondPage(pageTitle: "Second Page")));
            dataFromPrevScreen = await Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => SecondPage(pageTitle: "SecondPage")));
            if (dataFromPrevScreen != null) {
              showDialogWithParam(context, dataFromPrevScreen);
            }
          },
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  SecondPage({this.pageTitle});

  final String pageTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pageTitle)),
      body: Container(
        color: Colors.blue,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: <Widget>[
            Center(
              child: Text(
                "By clicking on Button you will go back and confirm that Android is better than iOS",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 50, left: 50),
              child: MaterialButton(
                minWidth: double.infinity,
                textColor: Colors.white,
                color: Colors.yellow,
                child: Text("Return 42"),
                onPressed: () async {
                  // TODO cant close dialog in the previous screen
                  final result = await showDialogWithParam(context, "Return 42");
                  if (result) {
                    Navigator.of(context).pop("42");
                  }
                },
              ),
            ),
            CupertinoButton(
              color: Colors.yellow,
              child: Text("Return AbErVaLlG"),
              onPressed: () async {
                bool result = await showDialogWithParam(context, "Return AbErVaLlG");
                if (result) {
                  Navigator.of(context).pop("AbErVaLlG");
                }
              },
            )
          ],
        ),
      ),
    );
  }
}
