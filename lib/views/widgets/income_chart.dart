import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class IncomeChart extends StatefulWidget {
  const IncomeChart({super.key});

  @override
  State<IncomeChart> createState() => _IncomeChartState();
}

class _IncomeChartState extends State<IncomeChart> {
  int touchedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 0.87,

      child: PieChart(
        getChartData(touchedIndex, (index) {
          setState(() {
            touchedIndex = index;
          });
        }),
      ),
    );
  }
}

PieChartData getChartData(int touchedIndex, Function(int) onTouch) {
  return PieChartData(
    sectionsSpace: 0,
    centerSpaceRadius: 25,

    pieTouchData: PieTouchData(
      enabled: true,
      touchCallback: (p0, pieTouchResponse) {
        onTouch(pieTouchResponse?.touchedSection?.touchedSectionIndex ?? -1);
      },
    ),
    sections: [
      PieChartSectionData(
        showTitle: false,
        value: 40,
        color: Colors.blue,
        title: 'Income',
        radius: touchedIndex == 0 ? 60 : 50,
      ),
      PieChartSectionData(
        showTitle: false,

        value: 25,
        color: Colors.red,
        title: 'Expenses',
        radius: touchedIndex == 1 ? 60 : 50,
      ),
      PieChartSectionData(
        value: 20,
        showTitle: false,

        color: Color(0xff064061),
        title: 'Savings',
        radius: touchedIndex == 2 ? 60 : 50,
      ),
      PieChartSectionData(
        value: 22,
        color: Color(0xffE2DECD),
        title: 'Investments',
        showTitle: false,
        radius: touchedIndex == 3 ? 60 : 50,
      ),
    ],
  );
}
