import 'package:flutter/material.dart';
import 'package:flutter_application_whatsapp/Chat.dart';
import 'package:flutter_application_whatsapp/Communities.dart';
import 'package:flutter_application_whatsapp/Update.dart';
import 'package:flutter_application_whatsapp/call.dart';

class WhatsappState extends StatefulWidget {
  const WhatsappState({super.key});

  @override
  State<WhatsappState> createState() => Whatsapp();
}


class Whatsapp extends State<WhatsappState>{
  
  int currentIndex=0;
  int intex=0;

final List<Widget> pages = [
    ChatsPage(),
    UpdatePage(),
    CommunitiesPage(),
    CallsPage()
  ];
  


@override
  Widget build(BuildContext context) {
    // TODO: implement build
     return Scaffold(
       body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){},
       backgroundColor: const Color.fromARGB(255, 85, 238, 90),
       child: Image.asset("assets/plus.png"),
      ),

     bottomNavigationBar: BottomNavigationBar(onTap: (intex){
      
       setState(() {
            currentIndex = intex;
          });
     
     },
        backgroundColor: Colors.black,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.white,
       currentIndex: currentIndex,
       items: [

         BottomNavigationBarItem(icon:  ImageIcon(AssetImage("assets/icon/chat.png"),
    color: Colors.white, ),label: "Chat"),
        BottomNavigationBarItem(icon:  ImageIcon(AssetImage("assets/icon/update.png"),
    color: Colors.white, ),label: "Update"),
    BottomNavigationBarItem(icon:  ImageIcon(AssetImage("assets/icon/communities.png"),
    color: Colors.white, ),label: "Communities"),
    BottomNavigationBarItem(icon:  ImageIcon(AssetImage("assets/icon/call.png"),
    color: Colors.white, ),label: "Call"),
  
       ],
     ),
     );
  }
}
     