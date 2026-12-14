import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:library_app/wallpaperScreen2.dart';

class Wallpaperscreen1 extends StatelessWidget {
  Wallpaperscreen1({super.key});

  final List<Color> color = [
    Colors.pinkAccent,
    Colors.deepOrangeAccent,
    Colors.teal,
  ];
  final List<Color> colorTone = [
    Colors.green,
    Colors.blueAccent,
    Colors.pinkAccent,
    Colors.purple,
    Colors.deepOrangeAccent,
    Colors.red,
    Colors.white10,
    Colors.yellow,
    Colors.brown,
    Colors.tealAccent,
    Colors.teal,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 60,
              width: 400,
              // color: Colors.white,
              margin: EdgeInsets.only(left: 20, top: 30, right: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 20,
                children: [
                  SizedBox(width: 10),

                  Text(
                    "Find Wallpaper...",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.w300,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  Spacer(),
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 10),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.only(left: 20, top: 40),

              child: Text(
                "Best of the month",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
              alignment: Alignment.topLeft,
            ),

            Container(
              height: 200,
              width: double.infinity,
              //color: Colors.red,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: color.map((e) {
                  return Container(
                    height: 200,
                    width: 130,

                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: e,
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                  );
                }).toList(),
              ),
            ),
            Container(
              height: 50,
              width: double.infinity,
              alignment: Alignment.topLeft,
              margin: EdgeInsets.only(left: 15),
              child: Text(
                "The Color Tone",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              width: double.infinity,
              height: 70,
              //color: Colors.white,
              margin: EdgeInsets.only(left: 10),
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: colorTone.map((e) {
                  return Container(
                    width: 60,
                    height: 60,
                    color: e,
                    margin: EdgeInsets.only(
                      left: 5,
                      right: 5,
                      top: 5,
                      bottom: 5,
                    ),
                  );
                }).toList(),
              ),
            ),
            Container(
              width: double.infinity,
              height: 50,
              margin: EdgeInsets.only(left: 15),
              child: Text(
                "Categories",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                height: 250,
                //margin: EdgeInsets.only(left: 10,right: 10),
                color: Colors.white10,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GridView.builder(
                    itemCount: 6,

                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 200,
                      mainAxisExtent: 150,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),

                    itemBuilder: (context, item) {
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  Wallpaperscreen2(ColorStr: colorTone[item]),
                            ),
                          );
                        },
                        child: Center(child: Container(color: colorTone[item])),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
