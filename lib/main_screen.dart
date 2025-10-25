import "package:camaron/screens/alerts.dart";
import "package:camaron/screens/home.dart";
import "package:camaron/screens/stats.dart";
import "package:flutter/material.dart";

///
/// Widget that represents main navigation screen
///
class MainScreen extends StatefulWidget {
  const MainScreen({ super.key });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  /// ================================
  ///           Data
  /// ================================


  ///
  /// Stores selected screen index
  ///
  // int _selectedScreen = 1;

  ///
  /// Available screens that we can navigate to
  ///
  // final List<Widget> _screens = const [
  //   HomeScreen(),
  //   AlertsScreen(),
  //   StatsScreen(),
  // ];

  ///
  /// Name 
  ///
  

  /// ================================
  ///          Navigation
  /// ================================
  /// 

  ///
  /// * Listener for navigation tap
  /// Changes displayed view
  /// 
  // void _onNavigation(int index) {
  //   setState(() { _selectedScreen = index; });
  // }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      ///
      /// Scroll view
      ///
      body: SingleChildScrollView(
        child: Container(

          ///
          /// Gradient background
          ///
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ 
                Color.fromARGB(255, 255, 130, 171),
                Color.fromARGB(255, 255, 183, 207), 
                Colors.white, 
                Color.fromARGB(255, 255, 250, 203), 
                Color.fromARGB(255, 255, 211, 179), 
                Colors.white, 
                Color.fromARGB(255, 208, 255, 253), 
                Color.fromARGB(255, 228, 189, 255), 
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight, 
            ),
          ),

          ///
          /// Sections
          ///
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: MediaQuery.of(context).size.height,
                child: HomeScreen(),
              ),

              ///
              /// Alerts
              ///
              SizedBox(
                width: double.infinity,
                child: AlertsScreen(),
              ),

              ///
              /// Stats
              ///
              SizedBox(
                width: double.infinity,
                child: StatsScreen(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}