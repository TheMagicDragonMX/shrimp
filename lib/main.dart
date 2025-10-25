import "package:camaron/main_screen.dart";
import "package:flutter/material.dart";

///
/// Where the whole thing executes
///
void main () {
  runApp( ShrimpApp() );
}

///
/// Main app widget
///
class ShrimpApp extends StatelessWidget {
  const ShrimpApp({ super.key });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      ///
      /// App title
      ///
      title: "Shrimp App",

      ///
      /// App content
      ///
      home: MainScreen(),

      ///
      /// Theme
      ///
      theme: ThemeData(
        fontFamily: "Delius"
      ),
    );
  }
}
