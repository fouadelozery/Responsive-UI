import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class DetailsIncomeChart extends StatefulWidget {
  const DetailsIncomeChart({super.key});

  @override
  State<DetailsIncomeChart> createState() => _DetailsIncomeChartState();
}

class _DetailsIncomeChartState extends State<DetailsIncomeChart> {
  int touchedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,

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
        titlePositionPercentageOffset: touchedIndex == 0 ? 1.5 : null,
        value: 40,
        color: Colors.blue,
        title: touchedIndex == 0 ? "Design Service" : "40%",
        radius: touchedIndex == 0 ? 60 : 50,
      ),
      PieChartSectionData(
        titlePositionPercentageOffset: touchedIndex == 1 ? 1.5 : null,

        value: 25,
        color: Colors.red,
        title: touchedIndex == 1 ? "Design Product" : "25%",
        radius: touchedIndex == 1 ? 60 : 50,
      ),
      PieChartSectionData(
        titlePositionPercentageOffset: touchedIndex == 2 ? 1.5 : null,

        value: 20,
        color: Color(0xff064061),
        title: touchedIndex == 2 ? "Product royalti" : "20%",
        radius: touchedIndex == 2 ? 60 : 50,
      ),
      PieChartSectionData(
        titlePositionPercentageOffset: touchedIndex == 3 ? 1.5 : null,

        value: 22,
        color: Color(0xffE2DECD),
        title: touchedIndex == 3 ? "other" : "22%",
        radius: touchedIndex == 3 ? 60 : 50,
      ),
    ],
  );
}
