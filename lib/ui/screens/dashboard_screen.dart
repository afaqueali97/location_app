import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rsu_mobile/controllers/screens/dashboard_screen_controller.dart';
import 'package:rsu_mobile/models/item_model.dart';
import 'package:rsu_mobile/models/survey_stats_model.dart';
import 'package:rsu_mobile/utils/colors.dart';
import 'package:rsu_mobile/ui/widgets/custom_scaffold.dart';
import 'package:pie_chart/pie_chart.dart' as pi;

/// Created By: Amjad Jamali Created on 13-Aug-2025
class DashboardScreen extends GetView<DashboardScreenController> {

  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      className: runtimeType.toString(),
      screenName: "Dashboard",
      scaffoldKey: controller.scaffoldKey,
      onRefresh: controller.fetchData,
      appBarHeight: 150,
      body: _getBody(),
    );
  }

  Widget _getBody() {
    controller.fetchData();
    return Obx(()=> Column(
        children: [

          // _buildPieChart(controller.stats.value),
          Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              child: Text('ASC Form Analysis', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),)),
          Row(
            children: [
              _statusCard(text: "Today's", count: controller.stats.value.today,
                  color: kBlueLightColor,
                  textColor: Color(0xFF213B3A),
              ),
              _statusCard(text: 'This Week', count: controller.stats.value.weekly,
                  textColor: Color(0xFF843838),
                  color: kRedLightColor
              ),
              _statusCard(text: 'Last Month', count: controller.stats.value.monthly,
                  textColor: Color(0xFF655A17),
                  color: kYellowLightColor
              ),

            ],
          ),


          _buildAreaChart(controller.stats.value.monthlyWiseData),
          // SizedBox(height: 60),
        ],
      ),
    );
  }



  Widget _statusCard({required String text, required String count, required Color color, required Color textColor}) {
    final double height = Get.height;
    final double width = Get.width;
    return Expanded(
      child: GestureDetector(
        onTap: ()=> controller.onTap(text),
        child: Container(
          height: height * 0.145,
          width: width * 0.2,
          alignment: Alignment.center,
          margin: EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: color,
            boxShadow: const [BoxShadow(color: kCardShadowColor, blurRadius:3)],
          ),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              children: [
                TextSpan(
                  text: count,
                  style: TextStyle(
                    fontSize: 36,
                    color: kBlackColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(
                  text: '\n\n$text',
                  style: TextStyle(
                    fontSize: 13,
                    color: textColor,
                  ),
                ),
              ],
            ),
          )
          ,
        ),
      ),
    );
  }



  Widget _buildPieChart(SurveyStatsModel stats) {
    final today = double.tryParse(stats.today) ?? 0;
    final weekly = double.tryParse(stats.weekly) ?? 0;
    final monthly = double.tryParse(stats.monthly) ?? 0;
    final total = today + weekly + monthly;

    return pi.PieChart(
      dataMap: {
        'Today: ${stats.today}':
        double.parse(stats.today),
        'Weekly: ${stats.weekly}':
        double.parse(stats.weekly),
        'Monthly: ${stats.monthly}':
        double.parse(stats.monthly)
      },
      animationDuration: const Duration(milliseconds: 800),
      chartLegendSpacing: 32,
      chartRadius: Get.width / 2,
      colorList: const [kPrimaryColor, kChartBlueColor, kChartYellowColor],
      initialAngleInDegree: 270,
      ringStrokeWidth: 40,
      // centerText: "Total: ${controller.stats.value.today}",
      legendOptions: const pi.LegendOptions(
        legendTextStyle: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
      chartValuesOptions: const pi.ChartValuesOptions(
        showChartValuesInPercentage: true,
        decimalPlaces: 1,
      ),
    );
  }

  Widget _buildPieChartNew(SurveyStatsModel stats) {
    final today = double.tryParse(stats.today) ?? 0;
    final weekly = double.tryParse(stats.weekly) ?? 0;
    final monthly = double.tryParse(stats.monthly) ?? 0;
    final total = today + weekly + monthly;

    return PieChart(
      PieChartData(
        startDegreeOffset: 270,
        centerSpaceRadius: 40, // similar to ringStrokeWidth
        sectionsSpace: 2,
        sections: [
          PieChartSectionData(
            value: today,
            color: kPrimaryColor,
            radius: 50,
            title: '${(today / total * 100).toStringAsFixed(1)}%',
            titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          PieChartSectionData(
            value: weekly,
            color: kChartBlueColor,
            radius: 50,
            title: '${(weekly / total * 100).toStringAsFixed(1)}%',
            titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          PieChartSectionData(
            value: monthly,
            color: kChartYellowColor,
            radius: 50,
            title: '${(monthly / total * 100).toStringAsFixed(1)}%',
            titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ],
      ),
      swapAnimationDuration: const Duration(milliseconds: 800),
    );
  }

  Widget _buildAreaChart(List<ItemModel> data) {
    final spots = List.generate(data.length, (index) {
      return FlSpot(index.toDouble(), double.tryParse(data[index].id) ?? 0.0);
    });

    final maxY = spots.map((e) => e.y).reduce((a, b) => a > b ? a : b) + 10;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: kGreyColor, width: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.symmetric(vertical: 24),
      padding: EdgeInsets.only(top: 24, right: 16),
      height: 250,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: (spots.length - 1).toDouble(),
          minY: 0,
          maxY: maxY < 20 ? 20 : maxY,
          gridData: FlGridData(show: true),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                getTitlesWidget: (value, meta) {
                  int index = value.toInt();
                  if (index >= 0 && index < data.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(data[index].title, style: const TextStyle(fontSize: 10)),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: kPrimaryColor,
              barWidth: 0.4,
              isStrokeCapRound: true,
              dotData: FlDotData(),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(colors: [kPrimaryColor.withAlpha(100), kLightGreyColor.withAlpha(100)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
              ),
            ),
          ],
        ),
      ),
    );
  }


}
