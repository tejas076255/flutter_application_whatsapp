import 'package:flutter/material.dart';

class  CommunitiesPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
     return Scaffold(
      body: SafeArea(child: Container(
        child: Column(
          children: [
             Padding(
               padding: const EdgeInsets.only(top:10,left: 10),
               child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Communities",style: TextStyle(fontSize: 20,color: Colors.white),),
                    Image.asset("assets/menu.png",color: Colors.white,height: 20,width: 25),
                  ],
               ),
             )
          ],
        ),
      )),
     );
  }
 }