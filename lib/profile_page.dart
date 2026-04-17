import 'dart:async';

import 'package:flutter/material.dart';
import 'package:keshva_credit_update/userAuth/apiDir/appApi.dart';
import 'package:shared_preferences/shared_preferences.dart';

class profile extends StatefulWidget {
  const profile({super.key});

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  Map<String,dynamic>? profiledata;
  bool isLoading=true;

  @override
  void initState() {
    super.initState();
    getdata();
  }

  void getdata() async{
    final prefs= await SharedPreferences.getInstance();
    String? token=prefs.getString("token");
    String? username=prefs.getString("username");
    if (token == null || username == null) {
      print("Token ya username missing");
      print("token:$token");
      print("username:$username");
      return;
    }

     final apiservice= api();
     final data= await apiservice.profile();
     setState(() {
       profiledata= data;
       isLoading =false;
    });
  }


  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E1235),
      appBar: AppBar(
        iconTheme:IconThemeData(color: Colors.white),
        backgroundColor: Color(0xFF2B2F55),
        title: Text("profile",style: TextStyle(color: Colors.white),),
      ),
      body: isLoading
        ? Center(child: CircularProgressIndicator())
          : profiledata==null
        ? Center(child: Text("data not found"))
          : Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 90,
              child: Card(
                        color: Color(0xFF2B2F55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Icon(Icons.person,color: Colors.white,),
                      SizedBox(width: 15),
                      Column(
                        children: [
                          Text("name",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),),
                        Text("${profiledata!["data"]["name"]}",
                        style: TextStyle(color: Colors.white,fontSize: 18),),
                        ],
                      )
                    ],

                  ),
                )),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 90,
              child: Card(
                color: Color(0xFF2B2F55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Icon(Icons.laptop,color: Colors.white),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("department",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),),
                          Text("${profiledata!["data"]["department"]}",
                              style: TextStyle(color: Colors.white,fontSize: 18)),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 90,
              child: Card(
                color: Color(0xFF2B2F55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Icon(Icons.location_on,color: Colors.white,),
                      SizedBox(width: 15,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("address",style: TextStyle(color: Colors.white,fontSize: 20, fontWeight: FontWeight.bold),),
                          Text("${profiledata!["data"]["address"]}", style: TextStyle(color: Colors.white,fontSize: 18)),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 90,
              child: Card(
                color: Color(0xFF2B2F55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Icon(Icons.call,color: Colors.white,),
                      SizedBox(width: 15,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("calling",style: TextStyle(color: Colors.white,fontSize: 20, fontWeight: FontWeight.bold),),
                          Text("${profiledata!["data"]["phone"]}", style: TextStyle(color: Colors.white,fontSize: 18)),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 90,
              child: Card(
                color: Color(0xFF2B2F55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      Icon(Icons.mail,color: Colors.white),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("username",style:TextStyle(color: Colors.white,fontSize:20,fontWeight: FontWeight.bold),),
                          Text("${profiledata!["data"]["empCred"]["username"]}", style: TextStyle(color: Colors.white,fontSize: 18))
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )
                ],
              ),
    ),
        );
  }
}
