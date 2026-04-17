import 'dart:async';
import 'package:flutter/material.dart';
import 'package:keshva_credit_update/animation.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:keshva_credit_update/logout_page.dart';
import 'package:keshva_credit_update/previous.dart';
import 'package:keshva_credit_update/profile_page.dart';
import 'package:keshva_credit_update/userAuth/apiDir/appApi.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';


class homepage extends StatefulWidget {
  const homepage({super.key});
  @override
  State<homepage> createState() => _homepageState();
}

class _homepageState extends State<homepage> {
  FocusNode nameFocus =FocusNode();
  FocusNode messageFocus =FocusNode();
  String? selectedDepartment;
  TextEditingController nameController = TextEditingController();
  TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E1235),
      appBar: AppBar(
        backgroundColor: Color(0xFF3E3E68),
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        title: Text(
          "Work update",
          style: TextStyle(color: Colors.white, fontSize: 22,fontWeight: FontWeight.bold),
        ),),

        drawer :Drawer(
          backgroundColor: Color(0xFF33335E),
          child: ListView(
            children: [
              ListTile(
                leading: Icon(Icons.person,color: Colors.white),

                onTap: (){
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> profile()));
                },
                title: Text("Profile",style: TextStyle(color: Colors.white)),
                horizontalTitleGap: 10,
              ),
                  SizedBox(height: 15),
                  ListTile(
                    leading: Icon(Icons.work,color:Colors.white,),
                    onTap: (){
                      Navigator.pop(context);
                      Navigator.push(context,MaterialPageRoute(builder: (context)=>previous_work()));
                    },
                    title: Text("Privious work update",style: TextStyle(color: Colors.white),),
                    horizontalTitleGap: 20,
                  ),

              SizedBox(height: 15),
              ListTile(
                leading:Icon(Icons.logout,color: Colors.white),
                title:Text("logout",style: TextStyle(color: Colors.white),),
                onTap: () async {
                  final prefs=await SharedPreferences.getInstance();
                  final String? token = prefs.getString("token");
                  await prefs.remove("token");

                  Navigator.pop(context);
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>login_page()),(route)=>false);
                },
              ),
             ],
          ),
        ),

      body: Container(
        margin: EdgeInsets.all(15),
        child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 70),
                Image.asset(
                  "assets/logo2.png",
                  width: 120,
                ),
                Container(
                  margin: EdgeInsets.all(15),
                  child: Card(
                      shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: Colors.white,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(15)),
                      color: Color(0xFF0E1235),
                      child: Padding(
                        padding:  EdgeInsets.all(20),
                        child: Column(
                          children: [
                            //visible?
                            Text(
                              "Daily Work Update",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                                //: SizedBox(),
                            SizedBox(height: 25),
                            SizedBox(
                                width: 300,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                      TextField(
                                        controller: nameController,
                                        focusNode: nameFocus,
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 15),
                                        decoration: InputDecoration(
                                            labelText: "Enter Name",

                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(color: Colors.red),
                                            ),

                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Colors.white, width: 2)),
                                            labelStyle: TextStyle(
                                                color: Colors.white,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold)),
                                      ),
                                    SizedBox(height: 25),
                                    DropdownButtonFormField<String>(
                                      dropdownColor: Color(0xFF13185A),
                                      items: [
                                        DropdownMenuItem(
                                          value: "Development",
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(Icons.laptop,color: Colors.yellow,size: 18),
                                                  SizedBox(width: 8),
                                                  Text("Development"),
                                                ],
                                              ),
                                              SizedBox(height: 2),
                                            ],
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: "Calling",
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(Icons.call,color: Colors.blue),
                                                  SizedBox(width: 10),
                                                  Text("Calling"),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: "Management",
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(Icons.group,color:Colors.white54),
                                                  SizedBox(width: 10),
                                                  Text("Management"),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 15),
                                      decoration: InputDecoration(
                                          labelText: "Department",
                                          labelStyle: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.red,
                                            )
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(15),
                                                  borderSide: BorderSide(
                                                  color: Colors.white, width: 2))),
                                      onChanged: (value) {
                                        setState(() {
                                          selectedDepartment = value;
                                        });
                                      },
                                    ),
                                    SizedBox(height: 25),
                                    TextField(
                                      controller: messageController,
                                      focusNode: messageFocus,
                                      style: TextStyle(color: Colors.white),
                                      decoration: InputDecoration(
                                          labelText: "work Description",
                                          labelStyle: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.red,
                                            )
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(15),
                                              borderSide: BorderSide(
                                                  color: Colors.white, width: 2))),
                                    ),
                                    SizedBox(height: 25),
                                    ElevatedButton(
                                      onPressed: () async {
                                        if (nameController.text.isEmpty ||
                                            messageController.text.isEmpty) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(SnackBar(
                                            content: Text("enter required detail"),
                                          ));
                                          return;
                                        }
                                          final apiService = api();
                                          await apiService.savedata(
                                            name: nameController.text,
                                            department: selectedDepartment ??
                                                "N/A",
                                            message: messageController.text,
                                          );
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => animation()));
                                        print("Name:${nameController.text}");
                                        print(
                                            "selectedDpartment:${selectedDepartment}");
                                        print(
                                            "work Description:${messageController.text}");
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                      ),
                                      child: Row(
                                        children: [
                                          SizedBox(width: 50),
                                          Center(child: Icon(Icons.check, color: Colors.black)),
                                          SizedBox(width: 10),
                                          Text(
                                            "Submit",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,),
                                            textAlign: TextAlign.center,
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ))
                          ],
                        ),
                      )),
                ),
                SizedBox(height: 160),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed :(){
                        print("instagram clicked");
        },
                      icon:  FaIcon(
                      FontAwesomeIcons.instagram,
                      color: Colors.pink,
                      size: 20,
                    ),),
                    SizedBox(width: 5),
                       IconButton(onPressed:(){
                         print(" Facebook clicked ");
                       },
                      icon: FaIcon(
                      FontAwesomeIcons.facebook,
                      color: Colors.blue,
                      size: 20,
                    ),
                    ) ,],

                ),
                Padding(
                  padding: const EdgeInsets.only(left: 25, right: 25),
                  child: Text(
                    "Reliable financial solutions in India.",
                    textAlign: TextAlign.center,style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                )
              ],
            )),
      ),
    );
  }
}