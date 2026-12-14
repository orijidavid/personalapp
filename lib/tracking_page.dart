
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

class TrackingPage extends StatefulWidget {
  const TrackingPage({super.key});

  @override
  State<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends State<TrackingPage> {
  int currentChart = 0;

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

  final NumberFormat currencyFormat =
  NumberFormat.currency(
    locale: 'en_NG',
    symbol: '₦',
    decimalDigits: 2,
  );

  final NumberFormat compactCurrency =
  NumberFormat.currency(
    locale: 'en_NG',
    symbol: '₦',
    decimalDigits: 0,
  );

  double get yearlyTotal {
    return monthlySpending.fold(
      0,
          (sum, amount) => sum + amount,
    );
  }

  double get chartTotal {
    int start = currentChart * 4;

    return monthlySpending
        .skip(start)
        .take(4)
        .fold(0, (sum, amount) => sum + amount);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDarkMode =
        Theme.of(context).brightness == Brightness.dark;

    final Color cardColor = colors.surface;
    final Color mutedColor = colors.onSurfaceVariant;
    final Color primaryColor = colors.primary;

    final int startIndex = currentChart * 4;

    final double highestValue = monthlySpending
        .skip(startIndex)
        .take(4)
        .reduce((a, b) => a > b ? a : b);

    return Scaffold(
      backgroundColor: colors.surface,

      appBar: AppBar(
        title: const Text(
          'Spending Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // YEARLY SUMMARY
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: isDarkMode
                    ? const Color(0xFF17365D)
                    : const Color(0xFF246BCE),
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [
                      const Icon(
                        Icons.account_balance_wallet_outlined,
                        color: Colors.white70,
                        size: 22,
                      ),
                      const SizedBox(width: 9),
                      const Text(
                        'Total Spending This Year',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  Text(
                    currencyFormat.format(yearlyTotal),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'January - December',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // CHART HEADING
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text(
                  '${months[startIndex]} - '
                      '${months[startIndex + 3]}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  compactCurrency.format(chartTotal),
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // CHART CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 22, 16, 12),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: colors.outlineVariant.withOpacity(0.4),
                ),
              ),

              child: AspectRatio(
                aspectRatio: 1.15,

                child: BarChart(
                  BarChartData(
                    maxY: highestValue * 1.3,
                    minY: 0,
                    alignment: BarChartAlignment.spaceAround,

                    borderData: FlBorderData(
                      show: false,
                    ),

                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (value) {
                        return FlLine(
                          color: colors.outlineVariant.withOpacity(0.4),
                          strokeWidth: 1,
                        );
                      },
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
                          reservedSize: 48,

                          getTitlesWidget: (value, meta) {
                            return Text(
                              '${(value / 1000).toStringAsFixed(0)}k',
                              style: TextStyle(
                                fontSize: 10,
                                color: mutedColor,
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

                            if (index < 0 || index > 3) {
                              return const SizedBox();
                            }

                            return Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Text(
                                months[startIndex + index],
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: mutedColor,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    barGroups: List.generate(4, (index) {
                      int dataIndex = startIndex + index;

                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: monthlySpending[dataIndex],
                            color: primaryColor,
                            width: 25,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(6),
                            ),
                          ),
                        ],
                      );
                    }),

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
                            currencyFormat.format(rod.toY),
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
            ),

            const SizedBox(height: 20),

            // CHART NAVIGATION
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

                  icon: const Icon(Icons.arrow_back, size: 18),
                  label: const Text('Previous'),

                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),
                ),

                Text(
                  '${currentChart + 1} of 3',
                  style: TextStyle(
                    color: mutedColor,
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

                  icon: const Icon(Icons.arrow_forward, size: 18),
                  label: const Text('Next'),

                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // SPENDING OVERVIEW
            const Text(
              'Spending Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: colors.outlineVariant.withOpacity(0.4),
                ),
              ),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.bar_chart_rounded,
                      color: primaryColor,
                      size: 25,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          'Spending Summary',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: colors.onSurface,
                          ),
                        ),

                        const SizedBox(height: 7),

                        Text(
                          'You spent ${currencyFormat.format(chartTotal)} '
                              'between ${months[startIndex]} '
                              'and ${months[startIndex + 3]}.',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.5,
                            color: mutedColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
