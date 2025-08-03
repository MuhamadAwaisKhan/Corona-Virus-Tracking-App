import 'dart:async';

import 'package:coronapp/countrieslist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pie_chart/pie_chart.dart';

import 'Model/mydatamodel.dart';
import 'Service/Utilities/servicestage.dart';

class worldstates extends StatefulWidget {
  const worldstates({super.key});

  @override
  State<worldstates> createState() => _worldstatesState();
}

class _worldstatesState extends State<worldstates>
    with TickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: Duration(seconds: 4),
  )..repeat();



  final colorlist = <Color>[Colors.blue, Colors.green, Colors.red];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.01),
              FutureBuilder(
                future: ServiceState.fetchworlddata(),
                builder: (context, AsyncSnapshot<mycoronadatamodel>snapshot) {
                  if (!snapshot.hasData) {
                    return Expanded(flex: 1,
                    child: SpinKitFadingCircle(
                      color: Colors.white,
                      size: 50.0,
                      controller: controller,
                    ),

                    );
                  } else {
                    return Column(
                      children: [
                        PieChart(
                          dataMap: {
                            "Total": double.parse(snapshot.data!.cases!.toString()),
                            "Recovered": double.parse(snapshot.data!.recovered!.toString()),
                            "Deaths": double.parse(snapshot.data!.deaths!.toString()),
                          },
                          animationDuration: Duration(milliseconds: 1200),
                          chartType: ChartType.ring,
                          colorList: colorlist,
                          chartRadius: MediaQuery.of(context).size.width / 3.2,
                          legendOptions: LegendOptions(
                            legendPosition: LegendPosition.left,
                          ),
                          chartValuesOptions: ChartValuesOptions(
                            showChartValuesInPercentage: true,
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: MediaQuery.of(context).size.height * 0.06,
                          ),
                          child: Card(
                            child: Column(
                              children: [
                                reusablerow(title: "Total", value: snapshot.data!.cases.toString()),
                                reusablerow(title: "Recovered", value: snapshot.data!.recovered.toString()),
                                reusablerow(title: "Deaths", value: snapshot.data!.deaths.toString(),),
                                reusablerow(title: "Active", value: snapshot.data!.active.toString(),),
                                reusablerow(title: "Critical", value: snapshot.data!.critical.toString(),),
                                reusablerow(title: "Today Deaths", value: snapshot.data!.todayDeaths.toString(),),
                                reusablerow(title: "Today Recovered", value: snapshot.data!.todayRecovered.toString(),),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>countrylist()));
                          },
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: Color(0xff1aa268),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                "Track Countries",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                 ),
                              ),
                            ),
                          ),
                        ),

                        ]
                    );
                  }
                },
              ),

            ],
          ),
        ),
      ),
    );
  }
}

class reusablerow extends StatelessWidget {
  String title, value;

  reusablerow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 10.0, right: 10.0, top: 10.0, bottom: 5.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [Text(title), Text(value)],
          ),
          SizedBox(height: 5),
        ],
      ),
    );
  }
}
