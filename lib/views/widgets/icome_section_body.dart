import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/details_income_chart.dart';
import 'package:responsive_ui/views/widgets/income_chart.dart';
import 'package:responsive_ui/views/widgets/income_details.dart';
import 'package:responsive_ui/utilles/size_configure.dart';

class InCome extends StatelessWidget {
  const InCome({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header: title + dropdown
          Row(
            children: [
              const Text(
                "InCome",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(width: 1, color: Colors.grey.shade300),
                  ),
                ),
                child: Row(
                  children: [
                    const Text(
                      "Monthly",
                      style: TextStyle(fontSize: 14, color: Color(0xff064061)),
                    ),
                    const SizedBox(width: 12),
                    Transform.rotate(
                      angle: -1.58,
                      child: const Icon(
                        Icons.arrow_back_ios_new_outlined,
                        color: Color(0xff064061),
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Body: charts + details
          const IncomeSectionBody(),
        ],
      ),
    );
  }
}

class IncomeSectionBody extends StatelessWidget {
  const IncomeSectionBody({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;

    if (width >= SizeConfigure.desketop && width < 1500) {
      return SizedBox(height: 300, child: DetailsIncomeChart());
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 200, child: IncomeChart()),
        const SizedBox(width: 20),
        const Expanded(flex: 2, child: IncomeDetails()),
      ],
    );
  }
}
