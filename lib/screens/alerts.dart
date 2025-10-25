import "package:camaron/models/models.dart";
import "package:flutter/material.dart";

///
/// Allows user to configure their alerts
///
class AlertsScreen extends StatefulWidget {
  const AlertsScreen({ super.key });

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {

  /// ================================
  ///           Data
  /// ================================
  
  ///
  /// Available vibration modes
  ///
  final List<VibrationMode> _vibrationModes = [
    VibrationMode(1, "Bajo"),
    VibrationMode(2, "Intermedio"),
    VibrationMode(3, "Alto"),
    VibrationMode(4, "Pulsos cortos"),
    VibrationMode(5, "Pulsos largos"),
    VibrationMode(6, "Eterno"),
  ];

  ///
  /// Available noise modes
  ///
  final List<NoiseMode> _noiseModes = [
    NoiseMode(1, "Bajo"),
    NoiseMode(2, "Intermedio"),
    NoiseMode(3, "Alto"),
    NoiseMode(4, "Pulsos cortos"),
    NoiseMode(5, "Pulsos largos"),
    NoiseMode(6, "Eterno"),
  ];
  
  @override
  Widget build(BuildContext context) { 
    return Padding(
      padding: EdgeInsetsGeometry.all(24),
      child: Column(
        children: [
          SizedBox(height: 40,),

          ///
          /// Screen header
          ///
          Column(
            children: [
              Icon(
                Icons.timer_outlined,
                size: 50,
              ),
              Text(
                "Alertas",
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "Personaliza la forma en la que te recordamos no estar jorobado",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),

          ///
          /// Vibrations section
          ///
          SizedBox(height: 40,),
          Column(
            children: [

              ///
              /// Header
              ///
              Align(
                alignment: Alignment.center,
                child: Text(
                    "Vibraciones",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                ),
              ),

              ///
              /// Vibrations list
              ///
              GridView.builder(

                ///
                /// Styling
                ///
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 3
                ),

                ///
                /// Vibration mode
                ///
                itemCount: _vibrationModes.length,
                itemBuilder: (context, index) {
                  final vibrationMode = _vibrationModes[index];
                  return ElevatedButton(

                    ///
                    /// Styling
                    ///
                    style: ButtonStyle(),

                    // TODO: Add listener
                    onPressed: () { },
                    child: Text(vibrationMode.label),
                  );
                },
              )
            ],
          ),

          ///
          /// Noises section
          ///
          SizedBox(height: 40),
          Column(
            children: [

              ///
              /// Header
              ///
              Align(
                alignment: Alignment.center,
                child: Text(
                    "Sonidos",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                ),
              ),

              ///
              /// Noises list
              ///
              SizedBox(height: 16),
              GridView.builder(

                ///
                /// Styling
                ///
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 3
                ),

                ///
                /// Noises mode
                ///
                itemCount: _noiseModes.length,
                itemBuilder: (context, index) {
                  final noiseMode = _noiseModes[index];
                  return ElevatedButton(

                    ///
                    /// Styling
                    ///
                    style: ButtonStyle(),

                    // TODO: Add listener
                    onPressed: () { },
                    child: Text(noiseMode.label),
                  );
                },
              )
            ],
          ),
        ],
      )
    );
  }
}