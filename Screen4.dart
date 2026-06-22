import 'package:flutter/material.dart' ;
import 'AllChats.dart' ;
import 'AllChatsCommunity.dart' ;
class Screen4 extends StatelessWidget{
  const Screen4({super.key});
  @override
  Widget build(BuildContext context ){
    return DefaultTabController(
        length : 2 ,
        child : Scaffold(
            backgroundColor : Colors.black ,
            body : Column(
                children : [
                  const TabBar(
                    indicatorColor: Colors.cyan,
                    indicatorSize: TabBarIndicatorSize.tab ,
                    labelColor: Colors.cyan,
                    unselectedLabelColor: Colors.grey,

                    tabs: [
                      Tab(text: "Chats"),
                      Tab(text: "Community"),
                    ],
                  ),

                  Expanded(
                      child: TabBarView(
                          children: [
                            ChatScreen() ,

                          ]
                      )
                  )
                ]
            )
        )
    ) ;
  }
}