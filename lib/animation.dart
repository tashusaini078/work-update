import 'dart:async';

import 'package:flutter/material.dart';
import 'package:keshva_credit_update/homepage.dart';
import 'package:lottie/lottie.dart';

class animation extends StatefulWidget {
  const animation({super.key});

  @override
  State<animation> createState() => _animationState();
}

class _animationState extends State<animation> {
  @override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>homepage())
      );}
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.asset("assets/ok.json"),
      ),

    );
  }
}
