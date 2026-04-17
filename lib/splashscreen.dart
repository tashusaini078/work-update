import 'dart:async';

import 'package:flutter/material.dart';
import 'package:keshva_credit_update/login/loginpage.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'homepage.dart';
import 'login_page.dart';

class splashscreen extends StatefulWidget {
  const splashscreen({super.key});

  @override
  State<splashscreen> createState() => _splashscreenState();
}

class _splashscreenState extends State<splashscreen> {
  @override
  void initState(){
    super.initState();
   login_state();
  }
  void login_state()async{
    await Future.delayed(Duration(seconds: 3));
    final prefs =await SharedPreferences.getInstance();
    final String? token=prefs.getString("token");
    if (token==null){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>login_page()));
    }
    else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>homepage()));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E1235),

      body:Center(
        child: Column(
          children: [
            SizedBox(height:250),
             Image.asset("assets/logo2.png",width:150),
            SizedBox(height: 2),
            Text("keshvacredit",style: TextStyle(color: Colors.white,fontFamily: "Courier", fontSize: 25, fontWeight: FontWeight.bold),),

            SizedBox(height: 50),
            Lottie.asset("assets/Coding.json",width: 150),
            // SizedBox(height: 70),
            // Text("keshvacredit",style: TextStyle(color: Colors.white,fontFamily: "Courier", fontSize: 22, fontWeight: FontWeight.bold),),
            SizedBox(height: 70),
            Padding(
              padding: EdgeInsets.only(top: 10,left: 25,right: 25),
               child:  Text("KeshvaCredit offers seamless and reliable financial solutions in India",
                  textAlign: TextAlign.center,style: TextStyle(color: Colors.white, fontSize: 15, fontFamily:"Poppins"),)

            ),
           SizedBox(height: 70),
          ],
        ),
      ) ,
    );
  }
}
