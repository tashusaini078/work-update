import 'package:flutter/material.dart';
import 'package:keshva_credit_update/homepage.dart';
import 'package:keshva_credit_update/userAuth/apiDir/appApi.dart';
import 'package:shared_preferences/shared_preferences.dart';

class login_page extends StatefulWidget {
  const login_page({super.key});

  @override
  State<login_page> createState() => _login_pageState();
}

class _login_pageState extends State<login_page> {
  bool hideText = true;

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFF0E1235),
        // appBar: AppBar(
        //   backgroundColor: Color(0xFF1C2047),
        //   title: Text("login page", style: TextStyle(
        //       color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),),
        // ),

        body: SingleChildScrollView(
          child: Container(
              margin: EdgeInsets.only(
                  top: 210, bottom: 35, left: 15, right: 15),
              child: Column(
                children: [
                  Text("Login to your account", style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: username,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                    decoration: InputDecoration(
                      hintText: " enter your email",
                      hintStyle: TextStyle(color: Colors.white60),
                      labelText: "Username",
                      labelStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2,),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.red, width: 2),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  TextFormField(
                    obscureText: hideText,
                    controller: password,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                    decoration: InputDecoration(
                        suffixIcon: IconButton(
                          icon: Icon(
                            hideText ? Icons.visibility_off : Icons.visibility,color: Colors.white,
                          ),
                          onPressed: () {
                            setState(() {
                              hideText = !hideText;
                            });
                          },
                        ),
                        hintText: " enter your password",
                        hintStyle: TextStyle(color: Colors.white60),
                        labelText: "Password",
                        labelStyle: TextStyle(color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white, width: 2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red, width: 2),
                          borderRadius: BorderRadius.circular(12),
                        )
                    ),
                  ),
                  SizedBox(height: 25),
                  SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(onPressed: () async {
                        if (username.text.isEmpty || password.text.isEmpty) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(
                            content: Text("enter required detail"),
                          ),);
                          return;
                        }

                        final apiservice = api();
                        final response = await apiservice.login(
                          username: username.text,
                          password: password.text,
                        );
                        if (response != null) {
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setString("username", username.text);
                          Navigator.push(context,
                              MaterialPageRoute(
                                  builder: (context) => homepage()));
                        }
                        else {
                          print("username or password not match");
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(
                                  "username or password not match"),));
                        }
                        print("username:${username.text}");
                        print("password:${password.text}");
                      },
                        style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.white),
                        child:
                        Text("login", style: TextStyle(color: Color(0xFF0E1235),
                            fontSize: 20,
                            fontWeight: FontWeight.bold),),
                      )
                  ),
                ],
              )
          ),
        ));
  }
}