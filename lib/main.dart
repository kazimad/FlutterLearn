import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:module_2_home_task/api/api_client.dart';
import 'package:module_2_home_task/models/photo.dart';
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
  dynamic dataFromPrevScreen;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => showOkDialog(context, dataFromPrevScreen),
      child: Scaffold(
        appBar: AppBar(
          title: Text(titleText),
        ),
        body: Container(
          color: Colors.yellow,
          child: Center(
            child: Text(
              "Press button below ",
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
          dataFromPrevScreen = await Navigator.of(context).push<String>(SlideRightRoute(page: SecondPage(pageTitle: "Second Page")));
//            dataFromPrevScreen = await Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => SecondPage(pageTitle: "SecondPage")));
            if (dataFromPrevScreen != null) {
              showOkDialog(context, dataFromPrevScreen);
            }
          },
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  SecondPage({this.pageTitle});

  final httpService = ApiClient().provideRestClient();

  final String pageTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pageTitle)),
      body: FutureBuilder(
          future: httpService.getPhotos(),
          builder: (BuildContext context, AsyncSnapshot<List<Photo>> snapshot) {
            if (snapshot.hasData) {
              return _buildResultWidget(snapshot.data, context);
            } else if (snapshot.hasError) {
              return _buildErrorWidget(snapshot.error.toString());
            } else {
              return _buildLoadingWidget();
            }
          }),
    );
  }
}

Widget _buildLoadingWidget() {
  return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Text("Loading data from API..."), CircularProgressIndicator()],
      ));
}

Widget _buildErrorWidget(String error) {
  return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("$error"),
        ],
      ));
}

Widget _buildResultWidget(List<Photo> listPhotos, BuildContext context) {
  return Center(
      child: ListView(
        children: listPhotos
            .map(
              (Photo photo) =>
              ListTile(
                  leading: FadeInImage.assetNetwork(placeholder: 'assets/loading.gif', image: photo.thumbnailUrl),
                  title: Text(photo.title ?? photo.id),
                  subtitle: Text("${photo.hashCode}"),
                  onTap: () {
                    popBackWithData(photo, context);
                  }),
        )
            .toList(),
      ));
}

popBackWithData(Photo photoToPop, BuildContext context) {
  Navigator.of(context).pop(photoToPop);
}
