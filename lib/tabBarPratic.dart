import 'package:flutter/material.dart';

class Tabbarpratic extends StatelessWidget {
  const Tabbarpratic({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,

      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar(
            splashBorderRadius: BorderRadius.circular(10),
            labelColor: Colors.green,
            indicatorColor: Colors.green,
            dividerColor: Colors.green,
            tabs: [
              Tab(icon: Icon(Icons.inbox), text: "Inbox"),
              Tab(icon: Icon(Icons.archive), text: "Archived"),
              Tab(icon: Icon(Icons.delete_outline), text: "Deleted"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Container(
              color: Colors.brown,
              child: Center(child: Text("Brown")),
            ),
           Container (
            color: Colors.pink,
            child: Center(child: Text("Pink")),
            ),
            Container (
              color: Colors.yellow,
              child: Center(child: Text("Yellow")),
            ),

          ],
        ),
      ),
    );
  }
}
