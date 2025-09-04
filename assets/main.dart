import 'package:flutter/material.dart';

/*
The purpose of this syntax is to import the Flutter Material Design library.
This gives access to built-in UI widgets based on Google's Material Design.

- import: Dart keyword to include external libraries
- package:flutter/: path to Flutter's Material package
- this is Essential for building flutter apps w/ a standard UI.
*/

void main() { // Entry point of a flutter app
  runApp(const MyApp()); //runApp() that initialize the app and attched the root widget(MyApp) to the screen,
  // creates an instance of the MyApp widget, that marked cont for compile-time (immutable)
}

/*
Entry point of the Flutter app.

- void main(): Starting point of any Dart/Flutter app
- runApp(): Attaches root widget to screen
- const MyApp(): Creates a constant instance of the app's main widget
*/

class MyApp extends StatelessWidget {
  //MyApp is a custom class that extends StatelessWidget
  //StatelessWidget - base class for widgets that do not hold mutable state
  const MyApp({super.key}); //constructor

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp( //app structure
      title: 'Hello Flutter',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey,
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(), //initial screen
    );
  }
}

/*
MyApp is the root widget of the application.

- StatelessWidget: No mutable state
- MaterialApp: Sets up navigation, themes, and home screen
- title: Shown in app switcher
- theme: Sets primary color theme
- home: First screen shown (MyHomePage)
*/

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold provides the basic visual layout structure (AppBar, Body, etc.)
      appBar: AppBar(
        title: const Text('Hello Flutter App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('assets/poster.jpg',
            width: 500,
            height: 500,),
            const SizedBox(height: 20),
            const Text(
              '"WINDBREAKER"',
            style:TextStyle(fontSize: 50, fontWeight: FontWeight.bold)
            ),
            const Text(
              'Wind Breaker is a South Korean manhwa written and illustrated by Yongseok Jo. The story follows Jay Ja-hyeon, a high school student who, after being coerced into joining the Hummingbird Crew, a biking team, discovers a new world beyond his studies. As he navigates the streets of Seoul, Jay faces fierce rivals and forms unexpected bonds, learning valuable life lessons about teamwork and resilience. The series blends high-octane sports action with heartfelt moments, showcasing Jays transformation from a studious perfectionist to a passionate cyclist',
            style:TextStyle(fontSize:30)
            )
          ],
        ),
      ),
    );
  }
}
