// import 'package:flutter/material.dart';
// import 'package:keshva_credit_update/login/optpage.dart';
//
// class loginpage extends StatefulWidget {
//   const loginpage({super.key});
//
//   @override
//   State<loginpage> createState() => _loginpageState();
// }
//
// class _loginpageState extends State<loginpage> {
//   TextEditingController mobilecontroller= TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFF202A77),
//       body: Center(
//         child: Column(
//           children: [
//             SizedBox(height: 350),
//             Container(
//               height: 200,
//               margin: EdgeInsets.all(15),
//               child: Card(
//                 color: Color(0xFF13185A),
//                 child: Container(
//                   margin: EdgeInsets.all(15),
//                   child: Column(
//                     children: [
//
//                       TextField(
//                         style: TextStyle(color: Colors.white),
//                         controller: mobilecontroller,
//                         keyboardType: TextInputType.phone,
//                         maxLength: 10,
//                         decoration: InputDecoration(
//                           labelText: "Enter mobile no.",
//                           labelStyle: TextStyle(color: Colors.white, fontSize:20,fontWeight: FontWeight.bold),
//                           enabledBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(15),
//                             borderSide: BorderSide(
//                               color: Colors.white,width: 2
//                             )
//                           )
//                         ),
//                       ),
//                       SizedBox(height: 30),
//                       ElevatedButton(
//                           onPressed:(){
//                             if(mobilecontroller.text.isEmpty){
//                             ScaffoldMessenger.of(context).showSnackBar(
//                                 SnackBar(
//                                   content: Text("please Enter mobile no."),
//
//                             ));}
//                             else if (mobilecontroller.length != 10) {
//
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 SnackBar(content: Text("Enter valid 10 digit mobile number")),
//                               );
//
//                             }
//
//                             Navigator.push(context,MaterialPageRoute(builder: (context)=>otppage()));
//                           },
//                           style: ElevatedButton.styleFrom(backgroundColor: Color(
//                               0xFF282D57),side: BorderSide(color: Colors.white,width: 2)),
//                               child: Text("login",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),)
//                       ),
//
//
//                     ],
//                   ),
//                 ),
//               ),
//             )
//           ],
//         ),
//
//       ),
//     );
//   }
// }
