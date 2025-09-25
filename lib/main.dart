import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'chatPage.dart';

const dGreen=Color(0XFF2ac0a6);
const dWhite=Colors.white;
const dBlack=Colors.black;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:HomePage(),
    );
  }
}
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: dBlack,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.menu,
        color: dWhite,
          size: 30,
        )),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search,
            color: dWhite,
            size: 30,
          )),
        ],
      ),
      body: Column(
        children: [
         MenueSection(),
          FavoriteSection(),
          Expanded(child:
              MesssageSection(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: ()=>{},child: const Icon(Icons.edit,
      size: 20,
        color: dWhite,
      ),
      backgroundColor: dGreen,
      ),
    );
  }
}

class MenueSection extends StatelessWidget {
  final List<String> menuItems =[
    "message","Online","Groups","Calls"
  ];
  MenueSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: dBlack,
      height: 100,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
     child: Padding(padding: const EdgeInsets.all(15),
         child: Row(
             children:
           menuItems.map((items){
             return Container(
             margin: EdgeInsets.only(right: 55),
              child: Text(items,
               style: GoogleFonts.inter(
               color:Colors.white60,
                 fontSize: 29,
               ),
               ),
               );
              }).toList(),

     ),

     ),
      ),
    );
  }
}

class FavoriteSection extends StatelessWidget {
  final List favoriteContacts =[
    {
      "name":"momo",
      "profile":"images/avatars/profile1.png"
    },
    {
      "name":"momo",
      "profile":"images/avatars/profile1.png"
    },
    {
      "name":"momo",
      "profile":"images/avatars/profile1.png"
    },
    {
      "name":"momo",
      "profile":"images/avatars/profile1.png"
    },
    {
      "name":"momo",
      "profile":"images/avatars/profile1.png"
    },
    {
      "name":"momo",
      "profile":"images/avatars/profile1.png"
    },
    {
      "name":"momo",
      "profile":"images/avatars/profile1.png"
    },
  ];
  FavoriteSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
     color: dBlack,
      child: Container(
        padding: EdgeInsets.symmetric(vertical:15),
        decoration: BoxDecoration(
          color: dGreen,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:[
                Container(
                  margin: EdgeInsets.only(left: 15),
                  child: Text("Favorites",
                  style: GoogleFonts.inter(
                    color: dWhite,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  ),
                ),
                IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz,
                color: dWhite,
                size: 24,
                )
                ),
              ],
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: favoriteContacts.map((contact){
                  return Container(
                    padding: EdgeInsets.only(right: 15),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(4 ),
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            color: dWhite,
                            shape: BoxShape.circle,

                          ),
                          child: CircleAvatar(
                            backgroundImage: AssetImage(contact["profile"]),
                            radius: 30,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          contact["name"],
                          style: GoogleFonts.inter(
                            color: dWhite,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          )
                        )
                      ],
                    ),
                  );
                }).toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
class MesssageSection extends StatelessWidget {
  final List messages =[
    {
      "senderProfile":"images/avatars/profile1.png",
      "name":"Raion",
      "message":"hello",
      "Under":1,
      "date":"12:50",
    },
    {
      "senderProfile":"images/avatars/profile1.png",
      "name":"Raion",
      "message":"hello",
      "Under":1,
      "date":"12:50",
    },
    {
      "senderProfile":"images/avatars/profile1.png",
      "name":"Raion",
      "message":"hello",
      "Under":1,
      "date":"12:50",
    },
    {
      "senderProfile":"images/avatars/profile1.png",
      "name":"Raion",
      "message":"hello",
      "Under":1,
      "date":"12:50",
    },
    {
      "senderProfile":"images/avatars/profile1.png",
      "name":"Raion",
      "message":"hello",
      "Under":1,
      "date":"12:50",
    },
    {
      "senderProfile":"images/avatars/profile1.png",
      "name":"Raion",
      "message":"hello",
      "Under":1,
      "date":"12:50",
    },
  ];
  MesssageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children:messages.map((message){
          return InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Chatpage()));
            },
            splashColor: dGreen,
            child: Container(
              padding:EdgeInsets.only(left: 30,right:10,top:15),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(4),
                    height: 62,
                    width: 62,
                    margin: EdgeInsets.only(right: 23),
                    decoration: BoxDecoration(
                      color: dWhite,
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage(message["senderProfile"]),)
                    ),
                  ),
                  Expanded(child: Column(children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                    Text(message["name"],
                    style: GoogleFonts.inter(
                      color: Colors.grey,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                      Wrap(
                        children: [
                          Text(message["message"],
                              style: GoogleFonts.inter(
                                color: dBlack,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              )
                          ),
                          ],
                        )
                       ],
                        ),
                        Column(
                          children: [
                            Text(message["date"],
                              style: GoogleFonts.inter(
                                color: dBlack,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        message["Under"]!=0?Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: dGreen,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            message["Under"].toString(),
                            style: GoogleFonts.inter(
                              color: dWhite,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ):Container(),
                      ],
                    ),
                  ],
                  )

                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}


