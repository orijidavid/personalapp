
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class TrackingPage extends StatefulWidget {
  const TrackingPage({super.key});

  @override
  State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {

  int currentChart = 0;

  // Sample monthly spending data (January - December)
  final List<double> monthlySpending = [
    15000, 22000, 18000, 25000,
    30000, 27000, 35000, 20000,
    28000, 40000, 32000, 45000,
  ];

  final List<String> months = [
    'Jan', 'Feb', 'Mar', 'Apr',
    'May', 'Jun', 'Jul', 'Aug',
    'Sep', 'Oct', 'Nov', 'Dec',
  ];

  // Calculate total yearly spending
  double get yearlyTotal {
    return monthlySpending.fold(
      0, (sum, amount) => sum + amount,
    );
  }

  // Calculate spending for the currently displayed 4 months
  double get chartTotal {
    int start = currentChart * 4;

    return monthlySpending
        .skip(start)
        .take(4)
        .fold(0, (sum, amount) => sum + amount);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Spending Tracker"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Yearly spending summary
            const Text(
              "Total Spending This Year",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "₦${yearlyTotal.toStringAsFixed(2)}",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            // Current chart heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text(
                  "${months[currentChart * 4]} - "
                      "${months[(currentChart * 4) + 3]}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "₦${chartTotal.toStringAsFixed(0)}",
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Bar chart
            AspectRatio(
              aspectRatio: 1.2,

              child: BarChart(
                BarChartData(

                  maxY: monthlySpending
                      .skip(currentChart * 4)
                      .take(4)
                      .reduce((a, b) => a > b ? a : b) * 1.3,

                  alignment: BarChartAlignment.spaceAround,

                  borderData: FlBorderData(
                    show: false,
                  ),

                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                  ),

                  titlesData: FlTitlesData(

                    topTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: false,
                      ),
                    ),

                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: false,
                      ),
                    ),

                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 45,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            '${(value / 1000).toStringAsFixed(0)}k',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),

                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 35,

                        getTitlesWidget: (value, meta) {
                          int index = value.toInt();
                          int monthIndex =
                              (currentChart * 4) + index;

                          if (index < 0 || index > 3) {
                            return const SizedBox();
                          }

                          return Padding(
                            padding: const EdgeInsets.only(
                              top: 10,
                            ),
                            child: Text(
                              months[monthIndex],
                              style: const TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Four monthly bars
                  barGroups: List.generate(4, (index) {

                    int dataIndex = (currentChart * 4) + index;

                    return BarChartGroupData(
                      x: index,

                      barRods: [
                        BarChartRodData(
                          toY: monthlySpending[dataIndex],
                          color: Colors.blue,
                          width: 25,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(5),
                          ),
                        ),
                      ],
                    );
                  }),

                  // Touch interaction
                  barTouchData: BarTouchData(
                    enabled: true,

                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (
                          group,
                          groupIndex,
                          rod,
                          rodIndex,
                          ) {
                        return BarTooltipItem(
                          '₦${rod.toY.toStringAsFixed(0)}',
                          const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Chart navigation
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                ElevatedButton.icon(
                  onPressed: currentChart > 0
                      ? () {
                    setState(() {
                      currentChart--;
                    });
                  }
                      : null,

                  icon: const Icon(Icons.arrow_back),
                  label: const Text("Previous"),
                ),

                Text(
                  "${currentChart + 1} of 3",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ElevatedButton.icon(
                  onPressed: currentChart < 2
                      ? () {
                    setState(() {
                      currentChart++;
                    });
                  }
                      : null,

                  icon: const Icon(Icons.arrow_forward),
                  label: const Text("Next"),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Spending information
            const Text(
              "Spending Overview",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              "You spent ₦${chartTotal.toStringAsFixed(2)} "
                  "between ${months[currentChart * 4]} "
                  "and ${months[(currentChart * 4) + 3]}.",
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
