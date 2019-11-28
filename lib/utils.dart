import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:module_2_home_task/models/photo.dart';

Future<SlideRightRoute>returnCustom(page){
  return Future.value(SlideRightRoute(page: page));
}
class SlideRightRoute extends PageRouteBuilder {
  final Widget page;

  SlideRightRoute({this.page})
      : super(
            pageBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) => page,
            transitionsBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget widget) =>
                SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(1, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: widget));
}

navigateBack(BuildContext context, String whatToReturn, [String command]) {
  switch (command) {
    default:
      Navigator.of(context).pop();
  }
}

showOkDialog(BuildContext context, [dynamic data]) {
  showDialog(
      context: context,
      builder: (context) => AlertDialog(
              backgroundColor: Colors.red,
              title: Text(data != null ? "title from prew screen" : " empty data"),
              content: Text(
                (data as Photo).title ?? " ",
                style: TextStyle(color: Colors.white),
              ),
              actions: <Widget>[
                MaterialButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text("ok"),
                ),
              ]));
}

Future<bool> showDialogWithParam(BuildContext context, String data) =>
    showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
                backgroundColor: Colors.red,
                title: Text("data to path back"),
                content: Text(
                  data,
                  style: TextStyle(color: Colors.white),
                ),
                actions: <Widget>[
                  MaterialButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    child: Text("true"),
                  ),
                  MaterialButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    child: Text("false"),
                  )
                ])) ??
    false;
