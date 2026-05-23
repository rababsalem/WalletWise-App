  import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:provider/provider.dart';
 import 'package:my_new_app/providers/postprovider.dart';
import 'package:my_new_app/other/Locals.dart'; //  إضافة ملف الترجمة

class ChartPageWidget extends StatelessWidget {
  const ChartPageWidget({super.key});

  static const List<Color> colorList = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.orange,
    Color.fromARGB(255, 7, 16, 100),
    Color.fromARGB(255, 184, 26, 199),
    Color.fromARGB(255, 161, 190, 31),
    Color.fromARGB(255, 116, 19, 206),
    Color.fromARGB(255, 84, 161, 224),
  ];

  static const List<Color> colorListSmall = [
    Colors.green,
    Colors.red,
  ];

  @override
  Widget build(BuildContext context) {
    final locals = Locals.of(context);
    final provideritem = Provider.of<PostProvider>(context);
    final provider = Provider.of<PostProvider>(context);

    // بيانات الشارت الصغير: Income / Expense
    final double income = provider.maxValue;
    final double expense = provideritem.expensefun;
    final double total = income + expense;

    final Map<String, double> dataMapSmall = {
      locals?.incomeTransleted ?? "Income": income,
      locals?.expenseTransleted ?? "Expense": expense,
    };

    // بيانات الشارت الكبير: جميع العناصر من Provider
    final allData = provideritem.allAmounts;
    final double totalItems = allData.values.fold(0, (a, b) => a + b);

    final Map<String, double> dataMap = {};
    if (totalItems > 0) {
      dataMap.addAll(allData);
    } else {
      dataMap[locals?.noDataTransleted ?? "No Data"] = 1;
    }

    // حساب أفضل 3 فئات (Top 3)
    final top3 = allData.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final top3List = top3.take(3).toList();

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // الشارت الصغير: Income / Expense
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              shadowColor: Colors.black38,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      locals?.incomeVsExpenseTransleted ?? 'Income vs Expense',
                      style: const TextStyle(
                          fontSize: 20,
                          fontFamily: 'lato',
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 300,
                      child: PieChart(
                        dataMap: dataMapSmall, //income&expense
                        chartType: ChartType.disc,
                        colorList: colorListSmall,
                        chartValuesOptions: const ChartValuesOptions(
                          showChartValuesInPercentage: true,
                          showChartValuesOutside: true,
                          decimalPlaces: 0,
                          showChartValues: true,
                          chartValueStyle: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        legendOptions: const LegendOptions(
                          showLegends: true,
                          legendPosition: LegendPosition.bottom,
                          legendTextStyle: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // الشارت الكبير: التفاصيل
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              shadowColor: Colors.black38,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      locals?.categoryBreakdownTransleted ?? "CategoryBreakdown",
                      style: const TextStyle(
                          fontSize: 20,
                          fontFamily: 'lato',
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 450,
                      child: PieChart(
                        dataMap: dataMap,
                        chartType: ChartType.disc,
                        colorList: colorList,
                        chartValuesOptions: const ChartValuesOptions(
                          showChartValuesInPercentage: true,
                          showChartValuesOutside: true,
                          decimalPlaces: 0,
                          showChartValues: true,
                          chartValueStyle: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        legendOptions: const LegendOptions(
                          showLegends: true,
                          legendPosition: LegendPosition.bottom, //جعل كاتكري اسفل شارت
                          legendTextStyle: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
             Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(  locals?.Top3SpendingCategories ??  
                              'Top 3 Spending Categories',
                              style: const TextStyle(
                                fontSize: 20,
                                fontFamily: 'lato',
                                fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 12),
                            ...top3List.map((e) => Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 4.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(e.key,
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600)),
                                      Text("${e.value.toStringAsFixed(2)} \$",
                                          style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.redAccent)),
                                    ],
                                  ),
                                )),
                          ],
                        ),
                      ),
                    ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
