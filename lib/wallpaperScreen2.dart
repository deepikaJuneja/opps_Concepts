import 'package:flutter/material.dart';

class Wallpaperscreen2 extends StatelessWidget {
  Wallpaperscreen2({super.key, required this.ColorStr});
Color ColorStr ;

  // final List<Color> colorList = [
  //   Colors.red,
  //   Colors.blueGrey,
  //   Colors.lightGreen,
  //   Colors.orange,
  //   Colors.limeAccent,
  //   Colors.brown,
  //   Colors.pinkAccent,
  //   Colors.green
  // ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Nature",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                //textAlign: TextAlign.left,
                "36 Wallparper avaliable",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 40,),
              Expanded(

                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 200,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    mainAxisExtent: 270
                  ),
                  itemCount: 8,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    return Container(
                      height: 100,
                      width: 100,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: ColorStr,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
