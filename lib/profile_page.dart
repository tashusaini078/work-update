import 'dart:async';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
        backgroundColor: Color(0xFF181B45),
        bottom: PreferredSize(
            preferredSize: Size.fromHeight(70),
            child: Image.asset("assets/profileimage.png",height: 100,width: 100,),),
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
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.person,color: Colors.white,size: 40,),
                  SizedBox(width: 20),
                  Column(
                    mainAxisSize: MainAxisSize. min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Name",style: TextStyle(color: Colors.white,fontSize:18),),
                      SizedBox(height:3),
                      Text("${profiledata!["data"]["name"]}",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold))                    ],
                  )
                ],
              )
              ),
              Divider(
                color: Colors.white,
                thickness: 1,
              ),
              SizedBox(height: 20),
            SizedBox(
                height: 90,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.laptop,color: Colors.white),
                    SizedBox(width: 20),
                    Column(
                      mainAxisSize: MainAxisSize. min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Department",style: TextStyle(color: Colors.white,fontSize:18),),
                        SizedBox(height:3),
                        Text("${profiledata!["data"]["department"]}",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold))                    ],
                    )
                  ],
                )
            ),
            Divider(
              color: Colors.white,
              thickness: 2,
            ),
            SizedBox(height: 20),
            SizedBox(
                height: 90,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on,color: Colors.white,),
                    SizedBox(width: 20),
                    Column(
                      mainAxisSize: MainAxisSize. min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Address",style: TextStyle(color: Colors.white,fontSize:18),),
                        SizedBox(height:3),
                        Text("${profiledata!["data"]["address"]}",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold))                    ],
                    )
                  ],
                )
            ),
            Divider(
              color: Colors.white,
              thickness: 2,
            ),
            SizedBox(height: 20),
            SizedBox(
                height: 90,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.call,color: Colors.white,),
                    SizedBox(width: 20),
                    Column(
                      mainAxisSize: MainAxisSize. min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Phone",style: TextStyle(color: Colors.white,fontSize:18),),
                        SizedBox(height:3),
                        Text("${profiledata!["data"]["phone"]}",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold))                    ],
                    )
                  ],
                )
            ),
            Divider(
              color: Colors.white,
              thickness: 2,
            ),
            SizedBox(height: 20),
            SizedBox(
                height: 90,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.mail,color: Colors.white),
                    SizedBox(width: 20),
                    Column(
                      mainAxisSize: MainAxisSize. min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("username",style: TextStyle(color: Colors.white,fontSize:18),),
                        SizedBox(height:3),
                        Text("${profiledata!["data"]["empCred"]["username"]}",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold))                    ],
                    )
                  ],
                )
            ),

            // SizedBox(
            //   height: 90,
            //   child: Card(
            //     color: Color(0xFF0E1235),
            //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),
            //         side: BorderSide(color: Colors.white,width: 2)),
            //
            //     child: Padding(
            //       padding: const EdgeInsets.all(10),
            //       child: Row(
            //         crossAxisAlignment: CrossAxisAlignment.center,
            //
            //         children: [
            //           Icon(Icons.mail,color: Colors.white),
            //           SizedBox(width: 15),
            //           Column(
            //             crossAxisAlignment: CrossAxisAlignment.start,
            //             children: [
            //               Text("username",style:TextStyle(color: Colors.white,fontSize:20),),
            //               Text("${profiledata!["data"]["empCred"]["username"]}", style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold))
            //             ],
            //           )
            //         ],
            //       ),
            //     ),
            //   ),
            // )
          ],
        ),
    ),
        );
  }
}
