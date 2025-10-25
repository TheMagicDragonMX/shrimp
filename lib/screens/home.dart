import "package:flutter/material.dart";

///
/// Widget that represents the initial view, which shows
/// users posture and connection to the device
///
class HomeScreen extends StatelessWidget {
  const HomeScreen({ super.key });

  @override
  Widget build(BuildContext context) { 
    return Padding(
      padding: EdgeInsetsGeometry.all(18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          
          ///
          /// Status text
          ///
          Text(
            "Hey!",
            style: TextStyle(
              fontSize: 40, 
              fontWeight: FontWeight.w800,
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.directional(start: 10, end: 10),
            child: Text(
              "Tienes una postura muy mala 😟",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25, 
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          
          ///
          /// Shrimp image
          ///
          Align(
            alignment: Alignment.center,
            child: Image.asset(
              "assets/images/shrimp.png",
              width: MediaQuery.of(context).size.width * 0.80,
            ),
          )
        ],
      ),
    );
  }
}