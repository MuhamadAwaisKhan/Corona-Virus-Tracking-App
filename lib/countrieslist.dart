import 'package:coronapp/detailscreen.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import 'Service/Utilities/servicestage.dart';

class countrylist extends StatefulWidget {
  const countrylist({super.key});

  @override
  State<countrylist> createState() => _countrylistState();
}

class _countrylistState extends State<countrylist> {
  TextEditingController searchcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        // title: Text("Countries"),
        // centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                onChanged: (value) {
                  setState(() {});
                },

                controller: searchcontroller,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                  hintText: "Search with country name",
                  // border: OutlineInputBorder(
                  //   borderRadius: BorderRadius.circular(50.0),
                  //   borderSide: BorderSide(
                  //     color: Colors.blue,
                  //
                  //   ),
                  // ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(
                      50.0,
                    ), // Set your desired color
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                    borderRadius: BorderRadius.circular(50.0),

                    // Set your desired color
                  ),
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder(
                future: ServiceState.coutrieslistdata(),
                builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
                  if (!snapshot.hasData) {
                    return ListView.builder(
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Shimmer.fromColors(
                          highlightColor: Colors.grey.shade100,
                          baseColor: Colors.grey.shade700,
                          child: Column(
                            children: [
                              ListTile(
                                leading: Container(
                                  height: 50,
                                  width: 50,
                                  color: Colors.white,
                                ),
                                title: Container(
                                  height: 50,
                                  width: 89,
                                  color: Colors.white,
                                ),
                                subtitle: Container(
                                  height: 50,
                                  width: 89,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  } else {
                    return ListView.builder(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        String name = snapshot.data![index]['country'];
                        if (searchcontroller.text.isEmpty) {
                          return Column(
                            children: [
                              InkWell(
                                onTap: () {

                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DetailScreen(
                                          name: snapshot.data![index]['country'],
                                          image: snapshot.data![index]['countryInfo']['flag'],
                                          totalcases: snapshot.data![index]['cases'],
                                          totaldeath: snapshot.data![index]['deaths'],
                                          totalrecovered: snapshot.data![index]['recovered'],
                                          active: snapshot.data![index]['active'],
                                          critical: snapshot.data![index]['critical'],
                                          todayrecovered: snapshot.data![index]['todayRecovered'],
                                          todaydeath: snapshot.data![index]['todayDeaths'],
                                          test: snapshot.data![index]['tests'],
                                        ),
                                      ),
                                    );
                                  },


                                child: ListTile(
                                  leading: Image.network(
                                    snapshot
                                        .data![index]['countryInfo']['flag'],
                                    height: 50,
                                    width: 50,
                                  ),
                                  title: Text(snapshot.data![index]['country']),
                                  subtitle: Text(
                                    snapshot.data![index]['cases'].toString(),
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else if (name.toLowerCase().contains(
                          searchcontroller.text.toLowerCase(),
                        )) {
                          return Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => DetailScreen(
                                        name: snapshot.data![index]['country'],
                                        image: snapshot.data![index]['countryInfo']['flag'],
                                        totalcases: snapshot.data![index]['cases'],
                                        totaldeath: snapshot.data![index]['deaths'],
                                        totalrecovered: snapshot.data![index]['recovered'],
                                        active: snapshot.data![index]['active'],
                                        critical: snapshot.data![index]['critical'],
                                        todayrecovered: snapshot.data![index]['todayRecovered'],
                                        todaydeath: snapshot.data![index]['todayDeaths'],
                                        test: snapshot.data![index]['tests'],
                                      ),
                                    ),
                                  );
                                },
                                child: ListTile(
                                  leading: Image.network(
                                    snapshot
                                        .data![index]['countryInfo']['flag'],
                                    height: 50,
                                    width: 50,
                                  ),
                                  title: Text(snapshot.data![index]['country']),
                                  subtitle: Text(
                                    snapshot.data![index]['cases'].toString(),
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else {
                          return Container();
                        }
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
