import 'package:coronapp/worldstates.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class DetailScreen extends StatefulWidget {
  String name;
  String image;
  int totalcases,totaldeath,totalrecovered,active,critical,todayrecovered,todaydeath,test;
   DetailScreen({super.key,required this.name,
     required this.image,
     required this.totalcases,
     required this.totaldeath,
     required this.totalrecovered,
     required this.active,
     required this.critical,
     required this.todayrecovered,
     required this.todaydeath,
     required this.test,


   });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name,style: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Padding(
                padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.076),
                child: Card(
                  child: Column(
                    children: [
                      reusablerow(title: "Cases", value: widget.totalcases.toString()),
                      reusablerow(title: "Recovered", value: widget.totalrecovered.toString()),
                      reusablerow(title: "Deaths", value: widget.totaldeath.toString(),),
                      reusablerow(title: "Active", value: widget.active.toString(),),
                      reusablerow(title: "Critical", value: widget.critical.toString(),),
                      reusablerow(title: "Today Deaths", value: widget.todaydeath.toString(),),
                      reusablerow(title: "Today Recovered", value: widget.todayrecovered.toString(),),
                      reusablerow(title: "Tests", value: widget.test.toString(),),
                    ],
                  ),
                ),
              ),
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(widget.image),
              ),
              ]
          ),
        ],
      ),
    );
  }
}
