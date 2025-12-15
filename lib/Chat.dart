import 'package:flutter/material.dart';

class ChatsPage extends StatelessWidget{
  int currentIndex=0;

  List<String> names = [
    "Alex",
    "John",
    "David",
    "Sam",
    "Emma",
    "Sophia",
    "Chris",
    "Mark",
    "Leo",
    "Jude",
    "jack",
    "john",
    "will",
  ];
@override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: SafeArea(
        child: Container(
          child:  Column(
            
            children: [
              Row(
                   
                children: [
              
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Text("Whatsapp",style: TextStyle(fontSize:20,color: Colors.white),),
                  ),
                   Spacer(),
                   
                     Image.asset("assets/qr.png",height: 20,width: 25,color: Colors.white,),
                  SizedBox(width: 15,),
                  
                     Image.asset("assets/camera.png",height: 20,width: 25,color: Colors.white,),
                  SizedBox(width: 15,),
                  
                   Image.asset("assets/menu.png",height: 20,width: 25,color:Colors.white,),
                  
                   
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 30,right: 30,top:30),
                      child: TextFormField(
                        decoration: InputDecoration(
                          
                          prefixIcon: Image.asset("assets/find.png",color: Colors.white,),
                          prefixIconConstraints: BoxConstraints(
                            maxHeight: 20,minWidth: 20
                          ),
                          hintText: "ask Meta AI of Search",
                          hintStyle: TextStyle(color: Colors.white),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: Colors.white),
                          )
                        ),
                      ),
                    ),
                  ),
             
                ],
              ),
                   Expanded(child: ListView.builder(
                    itemCount: names.length,
                    itemBuilder: (context, index) {
                      return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      leading: Image.asset("assets/Man.png"),
                      title: Text(
                        names[index],
                        style: TextStyle(color: Colors.white),
                      ),
                      ),
                      );
                    },
                   )
                   ),
              
              ],
           ),
        ),
        
      
      ),
    );
  }
  
}