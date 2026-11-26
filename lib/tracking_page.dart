
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class TrackingPage extends StatefulWidget {
  const TrackingPage({super.key});

  @override
  State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {

  bool changeState = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tracking Page"),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 23),
        child: Column(
          children: [

            Center(
              child: AspectRatio(

                aspectRatio: 1.0,
                child: LineChart(
                  LineChartData(
                    borderData: FlBorderData(
                      border: const Border(
                        bottom: BorderSide(),
                        left: BorderSide(),
                      ),
                    ),


                    gridData: FlGridData(
                      show: true,
                      drawHorizontalLine: true,
                      drawVerticalLine: false,
                    ),

                    titlesData: FlTitlesData(
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),

                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),


                    ),

                    lineBarsData: [
                      LineChartBarData(
                        spots: changeState
                            ? getTheSpots(1)
                            : getTheSpots(0),
                        isCurved: true,
                        barWidth: 3,
                        color: Colors.blue,
                      ),

                      LineChartBarData(
                        spots: changeState
                            ? getTheSpots(2)
                            : getTheSpots(0),
                        isCurved: true,
                        barWidth: 3,
                        color: Colors.green,
                      ),
                    ],

                    lineTouchData: LineTouchData(
                      enabled: true,

                      touchTooltipData: LineTouchTooltipData(
                        getTooltipItems: (touchedSpots) {
                          return touchedSpots.map((spot) {
                            return LineTooltipItem(
                              spot.y.toString(),
                              const TextStyle(
                                color: Colors.white,
                              ),
                            );
                          }).toList();
                        },

                        getTooltipColor: (touchedSpot) => Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  changeState = !changeState;
                });
              },
              child: const Text("Change Chart"),
            ),

          ],
        ),
      ),
    );
  }

  List<FlSpot> getTheSpots(int i) {
    if (i == 1) {
      return [
        FlSpot(0, 2),
        FlSpot(1, 4),
        FlSpot(2, 3),
      ];
    } else if (i == 2) {
      return [
        FlSpot(0, 3),
        FlSpot(1, 5),
        FlSpot(2, 4),
      ];
    } else {
      return [
        FlSpot(0, 1),
        FlSpot(1, 3),
        FlSpot(2, 2),
      ];
    }
  }
}
