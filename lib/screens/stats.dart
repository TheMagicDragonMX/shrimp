import "dart:math";

import "package:fl_chart/fl_chart.dart";
import "package:flutter/material.dart";

///
/// Shows posture stats to the user
///
class StatsScreen extends StatefulWidget {
  const StatsScreen({ super.key });

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {

  /// ================================
  ///           Data
  /// ================================
  
  ///
  /// Stores random values for chart
  ///
  List<double> _values = [];

  /// ================================
  ///           Setup
  /// ================================
  
  @override
  void initState() {
    super.initState();

    // Generate random values
    final random = Random();
    _values = List.generate(20, (_) => random.nextDouble() * 100);
  }
  
  @override
  Widget build(BuildContext context) { 
    return Padding(
      padding: EdgeInsetsGeometry.all(18),
      child: Column(
        children: [
          SizedBox(height: 40,),
          SizedBox(height: 300),

          ///
          /// Screen header
          ///
          Column(
            children: [
              Icon(
                Icons.trending_up,
                size: 50,
              ),
              Text(
                "Estadísticas",
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "Visualiza tu posición a lo largo del día",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ),
          
          ///
          /// Chart
          ///
          SizedBox(
            height: 300,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
                titlesData: FlTitlesData(show: false), 
                barGroups: _values
                  .asMap()
                  .entries
                  .map((e) => BarChartGroupData(
                    x: e.key,
                    barRods: [
                      BarChartRodData(
                        toY: e.value,
                        color: Colors.blueAccent,
                        width: 10,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  ))
                  .toList(),
              ),
            ),
          ),
        
          SizedBox(height: 300),
        ],
      ),
    );
  }
}