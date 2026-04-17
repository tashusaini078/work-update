import 'package:flutter/material.dart';

class previous_work extends StatefulWidget {
  const previous_work({super.key});

  @override
  State<previous_work> createState() => _previous_workState();
}

class _previous_workState extends State<previous_work> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E1235),
      appBar: AppBar(
        iconTheme:IconThemeData(color: Colors.white),
        backgroundColor: Color(0xFF3E4477),
        title: Text("Previous work update",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),),
      ),
    );
  }
}
