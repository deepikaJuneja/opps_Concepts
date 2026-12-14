import 'package:flutter/material.dart';

class Apptabbar extends StatelessWidget {
   Apptabbar({super.key});
  final List<Map<String, dynamic>> menuList = [
    {
      "Icon": Icons.home,
      "Text": "Main",
    },{
      "Icon": Icons.recent_actors_sharp,
      "Text": "Recently Viewed",
    },{
      "Icon": Icons.favorite_sharp,
      "Text": "Favorite",
    },{
      "Icon": Icons.add_shopping_cart,
      "Text": "My bag",
    },{
      "Icon": Icons.location_on,
      "Text": "My Address",
    },{
      "Icon": Icons.settings,
      "Text": "Setting",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: 50,
      ),
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.yellowAccent,
        centerTitle: true,
        title: Text("Happy"),
        leading: IconButton(onPressed: (){
      
        }, icon: Icon(Icons.menu)),
        actions: [
          PopupMenuButton(color: Colors.pink, itemBuilder: (context){
            return [PopupMenuItem(child: Row(
              children: [
                Icon(Icons.settings),
                SizedBox(width: 10,),
                Text("Setting",style: TextStyle(color: Colors.grey),),
              ],
            ),),
              PopupMenuItem(child: Icon(Icons.home)),
              PopupMenuItem(child: Icon(Icons.call))

               ];
          }),
        ],
      
      ),
    );
  }
}
